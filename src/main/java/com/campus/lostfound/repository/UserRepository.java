package com.campus.lostfound.repository;

import com.campus.lostfound.entity.User;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class UserRepository {

    @PersistenceContext
    private EntityManager entityManager;

    // Save a new user
    public void save(User user) {
        entityManager.persist(user);
    }

    // Find user by email
    public User findByEmail(String email) {

        if (email == null || email.trim().isEmpty()) {
            return null;
        }

        List<User> users = entityManager.createQuery(
                        "SELECT u FROM User u " +
                                "WHERE LOWER(u.email) = :email",
                        User.class
                )
                .setParameter("email", email.trim().toLowerCase())
                .setMaxResults(1)
                .getResultList();

        return users.isEmpty() ? null : users.get(0);
    }

    // Find user by ID
    public User findById(Long id) {

        if (id == null) {
            return null;
        }

        return entityManager.find(User.class, id);
    }

    // Check whether email already exists
    public boolean existsByEmail(String email) {

        if (email == null || email.trim().isEmpty()) {
            return false;
        }

        List<Long> results = entityManager.createQuery(
                        "SELECT u.id FROM User u " +
                                "WHERE LOWER(u.email) = :email",
                        Long.class
                )
                .setParameter("email", email.trim().toLowerCase())
                .setMaxResults(1)
                .getResultList();

        return !results.isEmpty();
    }
}
