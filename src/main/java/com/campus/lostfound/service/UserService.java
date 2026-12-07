package com.campus.lostfound.service;

import com.campus.lostfound.entity.User;
import com.campus.lostfound.repository.UserRepository;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class UserService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    // Constructor injection
    public UserService(
            UserRepository userRepository,
            PasswordEncoder passwordEncoder) {

        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    // Register a new user
    public String registerUser(User user) {

        if (user.getName() == null ||
                user.getName().trim().isEmpty()) {
            return "Name is required";
        }

        if (user.getEmail() == null ||
                user.getEmail().trim().isEmpty()) {
            return "Email is required";
        }

        if (user.getPassword() == null ||
                user.getPassword().length() < 8) {
            return "Password must contain at least 8 characters";
        }

        String email = user.getEmail().trim().toLowerCase();

        // Check whether email already exists
        if (userRepository.existsByEmail(email)) {
            return "Email is already registered";
        }

        user.setName(user.getName().trim());
        user.setEmail(email);

        // Encrypt password using BCrypt
        user.setPassword(
                passwordEncoder.encode(user.getPassword())
        );

        user.setRole("STUDENT");

        userRepository.save(user);

        return "SUCCESS";
    }

    // Validate login
    @Transactional(readOnly = true)
    public User loginUser(String email, String password) {

        if (email == null || password == null) {
            return null;
        }

        User user = userRepository.findByEmail(
                email.trim().toLowerCase()
        );

        if (user == null) {
            return null;
        }

        // Verify BCrypt password
        if (passwordEncoder.matches(
                password,
                user.getPassword())) {
            return user;
        }

        return null;
    }

    // Find user by ID
    @Transactional(readOnly = true)
    public User getUserById(Long userId) {

        if (userId == null) {
            return null;
        }

        return userRepository.findById(userId);
    }
}
