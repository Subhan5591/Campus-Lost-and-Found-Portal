package com.campus.lostfound.repository;

import com.campus.lostfound.entity.Item;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;

import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class ItemRepository {

    @PersistenceContext
    private EntityManager entityManager;

    public void save(Item item) {
        entityManager.persist(item);
    }

    public Item findById(Long id) {
        return entityManager.find(Item.class, id);
    }

    public List<Item> findAll() {
        return entityManager.createQuery(
                "SELECT i FROM Item i ORDER BY i.id DESC",
                Item.class
        ).getResultList();
    }

    public List<Item> findByType(String itemType) {
        return entityManager.createQuery(
                        "SELECT i FROM Item i WHERE UPPER(i.itemType) = :type ORDER BY i.id DESC",
                        Item.class
                )
                .setParameter("type", itemType.toUpperCase())
                .getResultList();
    }

    public List<Item> findByReporterId(Long userId) {
        return entityManager.createQuery(
                        "SELECT i FROM Item i WHERE i.reportedBy.id = :userId ORDER BY i.id DESC",
                        Item.class
                )
                .setParameter("userId", userId)
                .getResultList();
    }

    public Item findByIdAndReporterId(Long itemId, Long userId) {
        List<Item> results = entityManager.createQuery(
                        "SELECT i FROM Item i WHERE i.id = :itemId AND i.reportedBy.id = :userId",
                        Item.class
                )
                .setParameter("itemId", itemId)
                .setParameter("userId", userId)
                .setMaxResults(1)
                .getResultList();

        return results.isEmpty() ? null : results.get(0);
    }

    public List<Item> searchItems(
            String keyword,
            String itemType,
            String category,
            String location) {

        StringBuilder jpql = new StringBuilder(
                "SELECT i FROM Item i WHERE 1=1"
        );

        if (keyword != null && !keyword.trim().isEmpty()) {
            jpql.append(
                    " AND (LOWER(i.title) LIKE :keyword OR LOWER(i.description) LIKE :keyword)"
            );
        }

        if (itemType != null && !itemType.trim().isEmpty()) {
            jpql.append(" AND UPPER(i.itemType) = :itemType");
        }

        if (category != null && !category.trim().isEmpty()) {
            jpql.append(" AND LOWER(i.category) = :category");
        }

        if (location != null && !location.trim().isEmpty()) {
            jpql.append(" AND LOWER(i.location) LIKE :location");
        }

        jpql.append(" ORDER BY i.id DESC");

        TypedQuery<Item> query =
                entityManager.createQuery(jpql.toString(), Item.class);

        if (keyword != null && !keyword.trim().isEmpty()) {
            query.setParameter(
                    "keyword",
                    "%" + keyword.trim().toLowerCase() + "%"
            );
        }

        if (itemType != null && !itemType.trim().isEmpty()) {
            query.setParameter("itemType", itemType.trim().toUpperCase());
        }

        if (category != null && !category.trim().isEmpty()) {
            query.setParameter("category", category.trim().toLowerCase());
        }

        if (location != null && !location.trim().isEmpty()) {
            query.setParameter(
                    "location",
                    "%" + location.trim().toLowerCase() + "%"
            );
        }

        return query.getResultList();
    }

    public boolean deleteByIdAndReporterId(Long itemId, Long userId) {
        int deleted = entityManager.createQuery(
                        "DELETE FROM Item i WHERE i.id = :itemId AND i.reportedBy.id = :userId"
                )
                .setParameter("itemId", itemId)
                .setParameter("userId", userId)
                .executeUpdate();

        return deleted > 0;
    }

    // Update status only for the report owner
    public boolean updateStatusByIdAndReporterId(
            Long itemId,
            Long userId,
            String status) {

        int updated = entityManager.createQuery(
                        "UPDATE Item i SET i.status = :status " +
                                "WHERE i.id = :itemId AND i.reportedBy.id = :userId"
                )
                .setParameter("status", status)
                .setParameter("itemId", itemId)
                .setParameter("userId", userId)
                .executeUpdate();

        return updated > 0;
    }

    // Dashboard: Lost and Found counts
    public long countByItemType(String itemType) {
        return entityManager.createQuery(
                        "SELECT COUNT(i) FROM Item i WHERE UPPER(i.itemType) = :type",
                        Long.class
                )
                .setParameter("type", itemType.toUpperCase())
                .getSingleResult();
    }

    // Dashboard: Resolved count
    public long countResolvedItems() {
        return entityManager.createQuery(
                        "SELECT COUNT(i) FROM Item i WHERE UPPER(i.status) = 'RESOLVED'",
                        Long.class
                )
                .getSingleResult();
    }
}
