enum ConflictChoice { keepLocal, keepRemote }

enum VersionOutcome { insert, update, conflict }

/// Decides whether a client write may change the server row.
/// A mismatch never discards either copy.
VersionOutcome decideVersion({
  required int? serverVersion,
  required int baseVersion,
}) {
  if (serverVersion == null) return VersionOutcome.insert;
  if (serverVersion == baseVersion) return VersionOutcome.update;
  return VersionOutcome.conflict;
}

/// The caller keeps both values until this returns. The unchosen copy is not deleted here.
T chooseConflict<T>({
  required ConflictChoice choice,
  required T local,
  required T remote,
}) {
  return switch (choice) {
    ConflictChoice.keepLocal => local,
    ConflictChoice.keepRemote => remote,
  };
}
