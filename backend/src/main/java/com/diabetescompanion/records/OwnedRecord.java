package com.diabetescompanion.records;

import com.diabetescompanion.common.JsonValues;
import jakarta.persistence.Column;
import jakarta.persistence.Id;
import jakarta.persistence.MappedSuperclass;
import java.time.LocalDateTime;
import java.util.LinkedHashMap;
import java.util.Map;

@MappedSuperclass
public abstract class OwnedRecord {

  @Id
  @Column(nullable = false, length = 36)
  public String id;

  @Column(nullable = false, length = 36)
  public String accountId;

  @Column(nullable = false)
  public int version;

  @Column(nullable = false)
  public LocalDateTime createdAt;

  @Column(nullable = false)
  public LocalDateTime updatedAt;

  @Column(nullable = false)
  public boolean deleted;

  public abstract void copyFrom(Map<String, Object> record);

  public abstract Map<String, Object> toRecord();

  public boolean sameClinical(Map<String, Object> incoming) {
    try {
      OwnedRecord other = getClass().getDeclaredConstructor().newInstance();
      other.copyFrom(incoming);
      return clinical(other.toRecord()).equals(clinical(toRecord()));
    } catch (ReflectiveOperationException exception) {
      throw new IllegalStateException(exception);
    }
  }

  protected Map<String, Object> baseRecord() {
    Map<String, Object> record = new LinkedHashMap<>();
    record.put("id", id);
    record.put("version", version);
    record.put("createdAt", JsonValues.writeTime(createdAt));
    record.put("updatedAt", JsonValues.writeTime(updatedAt));
    record.put("deleted", deleted);
    record.put("syncState", "synced");
    record.put("accountId", accountId);
    return record;
  }

  private static Map<String, Object> clinical(Map<String, Object> source) {
    Map<String, Object> copy = new LinkedHashMap<>(source);
    copy.remove("id");
    copy.remove("version");
    copy.remove("createdAt");
    copy.remove("updatedAt");
    copy.remove("syncState");
    copy.remove("deleted");
    copy.remove("accountId");
    return copy;
  }
}
