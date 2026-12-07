package com.diabetescompanion.sync;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalDateTime;

@Entity
@Table(name = "audit_events")
public class AuditEvent {

  @Id
  @Column(nullable = false, length = 36)
  private String id;

  @Column(nullable = false, length = 36)
  private String accountId;

  @Column(nullable = false, length = 40)
  private String entityType;

  @Column(nullable = false, length = 36)
  private String entityId;

  @Column(nullable = false, length = 40)
  private String action;

  @Column(nullable = false)
  private LocalDateTime createdAt;

  public static AuditEvent of(
      String accountId, String entityType, String entityId, String action, LocalDateTime createdAt) {
    AuditEvent event = new AuditEvent();
    event.id = java.util.UUID.randomUUID().toString();
    event.accountId = accountId;
    event.entityType = entityType;
    event.entityId = entityId;
    event.action = action;
    event.createdAt = createdAt;
    return event;
  }
}
