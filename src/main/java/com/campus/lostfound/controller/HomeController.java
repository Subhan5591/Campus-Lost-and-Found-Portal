package com.campus.lostfound.controller;

import com.campus.lostfound.entity.Item;
import com.campus.lostfound.entity.User;
import com.campus.lostfound.service.ItemService;
import com.campus.lostfound.service.UserService;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.Resource;
import org.springframework.core.io.FileSystemResource;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.UUID;

@Controller
public class HomeController {

    private final ItemService itemService;
    private final UserService userService;

    public HomeController(
            ItemService itemService,
            UserService userService) {
        this.itemService = itemService;
        this.userService = userService;
    }

    @Value("${app.upload-dir:uploads}")
    private String uploadDirectory;

    private Path getUploadPath() {
        return Paths.get(uploadDirectory)
                .toAbsolutePath()
                .normalize();
    }

    // Add dashboard statistics
    private void addDashboardStatistics(Model model) {
        model.addAttribute(
                "totalLost",
                itemService.getTotalLostItems()
        );

        model.addAttribute(
                "totalFound",
                itemService.getTotalFoundItems()
        );

        model.addAttribute(
                "totalResolved",
                itemService.getTotalResolvedItems()
        );
    }

    // Homepage
    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("items", itemService.getAllItems());

        addDashboardStatistics(model);

        return "home";
    }

    // Search and filter
    @GetMapping("/search")
    public String searchItems(
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String itemType,
            @RequestParam(required = false) String category,
            @RequestParam(required = false) String location,
            Model model) {

        model.addAttribute(
                "items",
                itemService.searchItems(
                        keyword, itemType, category, location
                )
        );

        model.addAttribute("keyword", keyword);
        model.addAttribute("selectedType", itemType);
        model.addAttribute("selectedCategory", category);
        model.addAttribute("location", location);
        model.addAttribute("searchPerformed", true);

        addDashboardStatistics(model);

        return "home";
    }

    // Report lost item page
    @GetMapping("/report-lost")
    public String reportLost(HttpSession session) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        return "report-lost";
    }

    // Report found item page
    @GetMapping("/report-found")
    public String reportFound(HttpSession session) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        return "report-found";
    }

    // My Reports page
    @GetMapping("/my-reports")
    public String myReports(
            HttpSession session,
            Model model) {

        Object sessionUserId =
                session.getAttribute("loggedInUser");

        if (!(sessionUserId instanceof Long)) {
            return "redirect:/login";
        }

        Long userId = (Long) sessionUserId;

        model.addAttribute(
                "myReports",
                itemService.getMyReports(userId)
        );

        return "my-reports";
    }

    // Open edit form for the logged-in user's own report
    @GetMapping("/items/edit/{id}")
    public String editItem(
            @PathVariable Long id,
            HttpSession session,
            Model model,
            RedirectAttributes redirectAttributes) {

        Object sessionUserId =
                session.getAttribute("loggedInUser");

        if (!(sessionUserId instanceof Long)) {
            return "redirect:/login";
        }

        Long userId = (Long) sessionUserId;

        Item item = itemService.getMyReportById(id, userId);

        if (item == null) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "Report not found or you are not authorized to edit it."
            );

            return "redirect:/my-reports";
        }

        model.addAttribute("item", item);

        return "edit-item";
    }

    // Save changes to the logged-in user's own report
    @PostMapping("/items/update")
    public String updateItem(
            @RequestParam Long itemId,
            @ModelAttribute Item updatedItem,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Object sessionUserId =
                session.getAttribute("loggedInUser");

        if (!(sessionUserId instanceof Long)) {
            return "redirect:/login";
        }

        Long userId = (Long) sessionUserId;

        boolean updated = itemService.updateMyReport(
                updatedItem,
                itemId,
                userId
        );

        if (updated) {
            redirectAttributes.addFlashAttribute(
                    "successMessage",
                    "Your report has been updated successfully!"
            );
        } else {
            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "Unable to update report. Check the details or your permission."
            );
        }

        return "redirect:/my-reports";
    }

    // Update status of the logged-in user's own report
    @PostMapping("/items/status")
    public String updateReportStatus(
            @RequestParam Long itemId,
            @RequestParam String status,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Object sessionUserId =
                session.getAttribute("loggedInUser");

        if (!(sessionUserId instanceof Long)) {
            return "redirect:/login";
        }

        Long userId = (Long) sessionUserId;

        boolean updated = itemService.updateMyReportStatus(
                itemId,
                userId,
                status
        );

        if (updated) {
            redirectAttributes.addFlashAttribute(
                    "successMessage",
                    "Report status updated successfully!"
            );
        } else {
            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "Unable to update status. Please check the report."
            );
        }

        return "redirect:/my-reports";
    }

    // Save lost or found item
    @PostMapping("/items/save")
    public String saveItem(
            @ModelAttribute Item item,
            @RequestParam(value = "image", required = false)
            MultipartFile image,
            HttpSession session,
            Model model,
            RedirectAttributes redirectAttributes) {

        Object sessionUserId =
                session.getAttribute("loggedInUser");

        if (!(sessionUserId instanceof Long)) {
            return "redirect:/login";
        }

        Long userId = (Long) sessionUserId;

        User loggedInUser = userService.getUserById(userId);

        if (loggedInUser == null) {
            session.invalidate();
            return "redirect:/login";
        }

        if (item.getItemType() == null ||
                (!"LOST".equalsIgnoreCase(item.getItemType()) &&
                        !"FOUND".equalsIgnoreCase(item.getItemType()))) {

            model.addAttribute("error", "Invalid item type");
            return getFormPage(item);
        }

        item.setItemType(item.getItemType().trim().toUpperCase());
        item.setReportedBy(loggedInUser);
        item.setStatus("OPEN");

        try {

            if (image != null && !image.isEmpty()) {

                if (image.getSize() > 5 * 1024 * 1024) {
                    model.addAttribute(
                            "error",
                            "Image must be below 5 MB"
                    );
                    return getFormPage(item);
                }

                String contentType = image.getContentType();

                if (contentType == null ||
                        !contentType.matches("image/(jpeg|png|webp)")) {

                    model.addAttribute(
                            "error",
                            "Only JPG, PNG and WEBP images are allowed"
                    );
                    return getFormPage(item);
                }

                Path uploadPath = getUploadPath();
                Files.createDirectories(uploadPath);

                String extension;

                switch (contentType) {
                    case "image/png":
                        extension = ".png";
                        break;
                    case "image/webp":
                        extension = ".webp";
                        break;
                    default:
                        extension = ".jpg";
                        break;
                }

                String fileName = UUID.randomUUID() + extension;

                Path destination =
                        uploadPath.resolve(fileName).normalize();

                if (!destination.startsWith(uploadPath)) {
                    throw new IOException("Invalid upload path");
                }

                try (var inputStream = image.getInputStream()) {
                    Files.copy(
                            inputStream,
                            destination,
                            StandardCopyOption.REPLACE_EXISTING
                    );
                }

                item.setImagePath(fileName);

                System.out.println("IMAGE SAVED: " + destination);
            }

            itemService.saveItem(item);

            System.out.println("ITEM SAVED SUCCESSFULLY");
            System.out.println("REPORTED BY USER ID: " + userId);

            if ("FOUND".equalsIgnoreCase(item.getItemType())) {
                redirectAttributes.addFlashAttribute(
                        "successMessage",
                        "Your Found Item has been reported successfully!"
                );
            } else {
                redirectAttributes.addFlashAttribute(
                        "successMessage",
                        "Your Lost Item has been reported successfully!"
                );
            }

            return "redirect:/";

        } catch (IOException | RuntimeException e) {

            e.printStackTrace();

            model.addAttribute(
                    "error",
                    "Unable to upload image or save item. Please try again."
            );

            return getFormPage(item);
        }
    }

    // Securely delete the logged-in user's own report
    @PostMapping("/items/delete")
    public String deleteMyReport(
            @RequestParam Long itemId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Object sessionUserId =
                session.getAttribute("loggedInUser");

        if (!(sessionUserId instanceof Long)) {
            return "redirect:/login";
        }

        Long userId = (Long) sessionUserId;

        boolean deleted =
                itemService.deleteMyReport(itemId, userId);

        if (deleted) {
            redirectAttributes.addFlashAttribute(
                    "successMessage",
                    "Your report has been deleted successfully!"
            );
        } else {
            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "Report not found or you are not authorized to delete it."
            );
        }

        return "redirect:/my-reports";
    }

    // Select correct form page
    private String getFormPage(Item item) {
        if ("FOUND".equalsIgnoreCase(item.getItemType())) {
            return "report-found";
        }

        return "report-lost";
    }

    // Display uploaded image
    @GetMapping("/uploads/{filename:.+}")
    @ResponseBody
    public ResponseEntity<Resource> showImage(
            @PathVariable String filename) {

        if (!filename.matches("[a-fA-F0-9-]+\\.(jpg|png|webp)")) {
            return ResponseEntity.badRequest().build();
        }

        Path uploadPath = getUploadPath();
        Path file = uploadPath.resolve(filename).normalize();

        if (!file.startsWith(uploadPath) ||
                !Files.isRegularFile(file)) {
            return ResponseEntity.notFound().build();
        }

        Resource resource = new FileSystemResource(file);

        MediaType mediaType;

        try {
            String contentType = Files.probeContentType(file);

            if ("image/png".equalsIgnoreCase(contentType)) {
                mediaType = MediaType.IMAGE_PNG;
            } else if ("image/webp".equalsIgnoreCase(contentType)) {
                mediaType = MediaType.parseMediaType("image/webp");
            } else {
                mediaType = MediaType.IMAGE_JPEG;
            }

        } catch (IOException e) {
            mediaType = MediaType.APPLICATION_OCTET_STREAM;
        }

        return ResponseEntity.ok()
                .contentType(mediaType)
                .body(resource);
    }
}
