package com.campus.lostfound.service;

import com.campus.lostfound.entity.Item;
import com.campus.lostfound.repository.ItemRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class ItemService {

    private final ItemRepository itemRepository;

    public ItemService(ItemRepository itemRepository) {
        this.itemRepository = itemRepository;
    }

    // Save item
    public void saveItem(Item item) {
        itemRepository.save(item);
    }

    // Find item by ID
    @Transactional(readOnly = true)
    public Item getItem(Long id) {
        return itemRepository.findById(id);
    }

    // Get all items
    @Transactional(readOnly = true)
    public List<Item> getAllItems() {
        return itemRepository.findAll();
    }

    // Get items by type
    @Transactional(readOnly = true)
    public List<Item> getItemsByType(String itemType) {
        return itemRepository.findByType(itemType);
    }

    // Get reports belonging to a user
    @Transactional(readOnly = true)
    public List<Item> getMyReports(Long userId) {
        return itemRepository.findByReporterId(userId);
    }

    // Get one report only if it belongs to the user
    @Transactional(readOnly = true)
    public Item getMyReportById(Long itemId, Long userId) {
        if (itemId == null || userId == null) {
            return null;
        }

        return itemRepository.findByIdAndReporterId(
                itemId,
                userId
        );
    }

    // Search and filter items
    @Transactional(readOnly = true)
    public List<Item> searchItems(
            String keyword,
            String itemType,
            String category,
            String location) {

        return itemRepository.searchItems(
                keyword,
                itemType,
                category,
                location
        );
    }

    // Delete only the user's own report
    public boolean deleteMyReport(Long itemId, Long userId) {
        if (itemId == null || userId == null) {
            return false;
        }

        return itemRepository.deleteByIdAndReporterId(
                itemId,
                userId
        );
    }

    // Update only the user's own report
    public boolean updateMyReport(Item updatedItem, Long itemId, Long userId) {

        if (updatedItem == null || itemId == null || userId == null) {
            return false;
        }

        Item existingItem =
                itemRepository.findByIdAndReporterId(itemId, userId);

        if (existingItem == null) {
            return false;
        }

        if (updatedItem.getTitle() == null ||
                updatedItem.getTitle().trim().isEmpty()) {
            return false;
        }

        if (updatedItem.getItemType() == null ||
                (!"LOST".equalsIgnoreCase(updatedItem.getItemType()) &&
                        !"FOUND".equalsIgnoreCase(updatedItem.getItemType()))) {
            return false;
        }

        existingItem.setTitle(updatedItem.getTitle().trim());
        existingItem.setDescription(updatedItem.getDescription());
        existingItem.setCategory(updatedItem.getCategory());
        existingItem.setLocation(updatedItem.getLocation());
        existingItem.setItemType(
                updatedItem.getItemType().trim().toUpperCase()
        );

        return true;
    }

    // Change status only for the user's own report
    public boolean updateMyReportStatus(
            Long itemId,
            Long userId,
            String status) {

        if (itemId == null || userId == null || status == null) {
            return false;
        }

        String normalizedStatus = status.trim().toUpperCase();

        if (!"OPEN".equals(normalizedStatus) &&
                !"RESOLVED".equals(normalizedStatus)) {
            return false;
        }

        return itemRepository.updateStatusByIdAndReporterId(
                itemId,
                userId,
                normalizedStatus
        );
    }

    // Dashboard: Total Lost Items
    @Transactional(readOnly = true)
    public long getTotalLostItems() {
        return itemRepository.countByItemType("LOST");
    }

    // Dashboard: Total Found Items
    @Transactional(readOnly = true)
    public long getTotalFoundItems() {
        return itemRepository.countByItemType("FOUND");
    }

    // Dashboard: Total Resolved Items
    @Transactional(readOnly = true)
    public long getTotalResolvedItems() {
        return itemRepository.countResolvedItems();
    }
}
