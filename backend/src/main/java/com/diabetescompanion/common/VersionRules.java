package com.diabetescompanion.common;

public enum VersionRules {
  INSERT,
  UPDATE,
  CONFLICT;

  public static VersionRules decide(Integer serverVersion, int baseVersion) {
    if (serverVersion == null) {
      return INSERT;
    }
    if (serverVersion == baseVersion) {
      return UPDATE;
    }
    return CONFLICT;
  }
}
