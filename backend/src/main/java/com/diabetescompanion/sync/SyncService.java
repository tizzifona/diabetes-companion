package com.diabetescompanion.sync;

import static com.diabetescompanion.sync.SyncModels.ChangeResult;
import static com.diabetescompanion.sync.SyncModels.WriteRequest;

import com.diabetescompanion.common.ApiException;
import com.diabetescompanion.common.RecordChecks;
import com.diabetescompanion.common.SyncAudit;
import com.diabetescompanion.common.VersionRules;
import com.diabetescompanion.records.HealthStore;
import com.diabetescompanion.records.OwnedRecord;
import com.diabetescompanion.records.RecordKind;
import java.time.Clock;
import java.time.LocalDateTime;
import java.time.ZoneOffset;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionTemplate;

@Service
public class SyncService {

  private static final Logger log = LoggerFactory.getLogger(SyncService.class);
  private static final int MAX_BATCH = 100;

  private final HealthStore healthStore;
  private final AuditEventRepository auditEvents;
  private final Clock clock;
  private final TransactionTemplate transactions;

  public SyncService(
      HealthStore healthStore,
      AuditEventRepository auditEvents,
      Clock clock,
      PlatformTransactionManager transactionManager) {
    this.healthStore = healthStore;
    this.auditEvents = auditEvents;
    this.clock = clock;
    this.transactions = new TransactionTemplate(transactionManager);
  }

  public ChangeResult write(String accountId, String entityType, String entityId, WriteRequest request) {
    ChangeResult result = transactions.execute(status -> apply(accountId, entityType, entityId, request));
    if (result == null) {
      throw new ApiException(500, "invalid");
    }
    return result;
  }

  public List<ChangeResult> upload(String accountId, List<Map<String, Object>> changes) {
    if (changes == null) {
      throw new ApiException(400, "required");
    }
    if (changes.size() > MAX_BATCH) {
      throw new ApiException(400, "too_long");
    }
    List<ChangeResult> results = new ArrayList<>();
    for (Map<String, Object> change : changes) {
      String entityType = text(change.get("entityType"));
      String entityId = text(change.get("entityId"));
      int baseVersion = change.get("baseVersion") instanceof Number number ? number.intValue() : 0;
      String operation = text(change.get("operation"));
      Map<String, Object> record = map(change.get("record"));
      try {
        results.add(write(accountId, entityType, entityId, new WriteRequest(baseVersion, operation, record)));
      } catch (ApiException exception) {
        results.add(new ChangeResult(entityType, entityId, "rejected", 0, exception.issue(), null));
      }
    }
    return results;
  }

  @Transactional(readOnly = true)
  public List<ChangeResult> changes(String accountId, LocalDateTime since) {
    List<ChangeResult> results = new ArrayList<>();
    for (RecordKind kind : RecordKind.values()) {
      for (OwnedRecord row : healthStore.list(kind, accountId, since)) {
        results.add(new ChangeResult(kind.wireName(), row.id, "stored", row.version, null, row.toRecord()));
      }
    }
    return results;
  }

  private ChangeResult apply(String accountId, String entityType, String entityId, WriteRequest request) {
    requireUuid(entityId);
    RecordKind kind = RecordKind.fromWire(entityType);
    String operation = request == null || request.operation() == null ? "upsert" : request.operation();
    if (!"upsert".equals(operation) && !"delete".equals(operation)) {
      throw new ApiException(400, "invalid");
    }
    Map<String, Object> record = request == null ? null : request.record();
    boolean deleting = "delete".equals(operation);
    if (!deleting && (record == null || record.isEmpty())) {
      throw new ApiException(400, "required");
    }
    if (record != null && record.get("id") != null && !entityId.equals(record.get("id").toString())) {
      throw new ApiException(400, "invalid");
    }

    OwnedRecord existing = healthStore.find(kind, entityId).orElse(null);
    if (existing != null && !accountId.equals(existing.accountId)) {
      throw new ApiException(409, "id_in_use");
    }

    LocalDateTime now = LocalDateTime.ofInstant(clock.instant(), ZoneOffset.UTC);
    if (!deleting) {
      RecordChecks.check(kind.wireName(), record, now);
    }

    int baseVersion = request == null ? 0 : request.baseVersion();
    if (existing != null && record != null && existing.deleted == deleting && existing.sameClinical(record)) {
      log.info(SyncAudit.line(kind.wireName(), entityId, "unchanged"));
      return result(kind, existing, "unchanged");
    }

    VersionRules decision = VersionRules.decide(existing == null ? null : existing.version, baseVersion);
    if (decision == VersionRules.CONFLICT) {
      log.info(SyncAudit.line(kind.wireName(), entityId, "conflict"));
      auditEvents.save(AuditEvent.of(accountId, kind.wireName(), entityId, "conflict", now));
      return result(kind, existing, "conflict");
    }

    OwnedRecord row = existing == null ? kind.newRow() : existing;
    if (existing == null) {
      row.id = entityId;
      row.accountId = accountId;
      row.version = 1;
      row.createdAt = now;
    } else {
      row.version = row.version + 1;
    }
    row.updatedAt = now;
    row.deleted = deleting;
    if (record != null) {
      row.copyFrom(record);
    }
    if (existing == null) {
      healthStore.persist(row);
    }
    String outcome = deleting ? "deleted" : existing == null ? "inserted" : "updated";
    auditEvents.save(AuditEvent.of(accountId, kind.wireName(), entityId, outcome, now));
    log.info(SyncAudit.line(kind.wireName(), entityId, outcome));
    return result(kind, row, outcome);
  }

  private static ChangeResult result(RecordKind kind, OwnedRecord row, String outcome) {
    return new ChangeResult(kind.wireName(), row.id, outcome, row.version, null, row.toRecord());
  }

  private static void requireUuid(String id) {
    try {
      UUID.fromString(id);
    } catch (IllegalArgumentException | NullPointerException exception) {
      throw new ApiException(400, "invalid");
    }
  }

  private static String text(Object value) {
    return value == null ? null : value.toString();
  }

  @SuppressWarnings("unchecked")
  private static Map<String, Object> map(Object value) {
    if (value instanceof Map<?, ?> raw) {
      return (Map<String, Object>) raw;
    }
    return null;
  }
}
