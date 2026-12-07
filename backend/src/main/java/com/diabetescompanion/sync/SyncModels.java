package com.diabetescompanion.sync;

import java.util.Map;

public final class SyncModels {

  private SyncModels() {}

  public record WriteRequest(int baseVersion, String operation, Map<String, Object> record) {}

  public record ChangeResult(
      String entityType,
      String entityId,
      String outcome,
      int serverVersion,
      String issue,
      Map<String, Object> record) {}
}
