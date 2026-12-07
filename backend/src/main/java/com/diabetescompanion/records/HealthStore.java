package com.diabetescompanion.records;

import jakarta.persistence.EntityManager;
import jakarta.persistence.criteria.CriteriaBuilder;
import jakarta.persistence.criteria.CriteriaDelete;
import jakarta.persistence.criteria.CriteriaQuery;
import jakarta.persistence.criteria.Predicate;
import jakarta.persistence.criteria.Root;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Repository;

@Repository
public class HealthStore {

  private final EntityManager entityManager;

  public HealthStore(EntityManager entityManager) {
    this.entityManager = entityManager;
  }

  public Optional<OwnedRecord> find(RecordKind kind, String id) {
    return Optional.ofNullable(entityManager.find(kind.entity(), id));
  }

  public void persist(OwnedRecord row) {
    entityManager.persist(row);
  }

  public List<OwnedRecord> list(RecordKind kind, String accountId, LocalDateTime since) {
    return new ArrayList<>(listOf(kind.entity(), accountId, since));
  }

  public void deleteAccount(String accountId) {
    for (RecordKind kind : RecordKind.values()) {
      deleteOf(kind.entity(), accountId);
    }
    entityManager.flush();
    entityManager.clear();
  }

  private <T extends OwnedRecord> List<T> listOf(Class<T> type, String accountId, LocalDateTime since) {
    CriteriaBuilder builder = entityManager.getCriteriaBuilder();
    CriteriaQuery<T> query = builder.createQuery(type);
    Root<T> root = query.from(type);
    List<Predicate> predicates = new ArrayList<>();
    predicates.add(builder.equal(root.get("accountId"), accountId));
    if (since != null) {
      predicates.add(builder.greaterThan(root.get("updatedAt"), since));
    }
    query.where(predicates.toArray(Predicate[]::new));
    query.orderBy(builder.asc(root.get("updatedAt")));
    return entityManager.createQuery(query).getResultList();
  }

  private <T extends OwnedRecord> void deleteOf(Class<T> type, String accountId) {
    CriteriaBuilder builder = entityManager.getCriteriaBuilder();
    CriteriaDelete<T> delete = builder.createCriteriaDelete(type);
    Root<T> root = delete.from(type);
    delete.where(builder.equal(root.get("accountId"), accountId));
    entityManager.createQuery(delete).executeUpdate();
  }
}
