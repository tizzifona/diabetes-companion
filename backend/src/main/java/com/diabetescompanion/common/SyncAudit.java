package com.diabetescompanion.common;

/// Log line for a sync decision. It names the record and the outcome only.
public final class SyncAudit {

  private SyncAudit() {}

  public static String line(String entityType, String entityId, String outcome) {
    return "record " + entityType + " " + entityId + " " + outcome;
  }
}
