package com.diabetescompanion.sync;

import org.springframework.data.jpa.repository.JpaRepository;

public interface AuditEventRepository extends JpaRepository<AuditEvent, String> {

  void deleteByAccountId(String accountId);
}
