
package com.campus.lostfound.controller;

import com.campus.lostfound.entity.User;
import com.campus.lostfound.service.UserService;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class AuthController {

    @Autowired
    private UserService userService;

    // Show registration page
    @GetMapping("/register")
    public String showRegisterPage() {
        return "register";
    }

    // Process registration
    @PostMapping("/register")
    public String registerUser(
            @ModelAttribute User user,
            Model model,
            RedirectAttributes redirectAttributes) {

        String result = userService.registerUser(user);

        if ("SUCCESS".equals(result)) {
            redirectAttributes.addFlashAttribute(
                    "successMessage",
                    "Registration successful! Please login."
            );
            return "redirect:/login";
        }

        model.addAttribute("errorMessage", result);
        return "register";
    }

    // Show login page
    @GetMapping("/login")
    public String showLoginPage() {
        return "login";
    }

    // Process login
    @PostMapping("/login")
    public String loginUser(
            @RequestParam String email,
            @RequestParam String password,
            HttpSession session,
            Model model) {

        User user = userService.loginUser(email, password);

        if (user == null) {
            model.addAttribute(
                    "errorMessage",
                    "Invalid email or password."
            );
            return "login";
        }

        session.setAttribute("loggedInUser", user.getId());
        session.setAttribute("loggedInUserName", user.getName());
        session.setAttribute("loggedInUserRole", user.getRole());

        return "redirect:/";
    }

    // Logout
    @GetMapping("/logout")
    public String logout(
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        session.invalidate();

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "You have logged out successfully."
        );

        return "redirect:/login";
    }

    // Temporary controller test
    @GetMapping("/test-auth")
    @ResponseBody
    public String testAuth() {
        return "AuthController is working!";
    }
}
