package ua.lpnu.lostfound.controller;

import org.springframework.web.bind.annotation.*;
import ua.lpnu.lostfound.model.Item;
import ua.lpnu.lostfound.repository.ItemRepository;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api")
public class ItemRestController {

    private final ItemRepository itemRepository;

    public ItemRestController(ItemRepository itemRepository) {
        this.itemRepository = itemRepository;
    }

    @GetMapping("/items")
    public List<Item> getFilteredItems(@RequestParam(required = false) String type,
                                       @RequestParam(required = false) Integer categoryId,
                                       @RequestParam(required = false) Integer districtId,
                                       @RequestParam(required = false) String status,
                                       @RequestParam(required = false) String keyword) {
        return itemRepository.searchItems(type, categoryId, districtId, status, keyword);
    }

    @GetMapping("/stats")
    public Map<String, Long> getStatistics() {
        return Map.of(
                "totalItems", itemRepository.count(),
                "lostCount", itemRepository.countByType("lost"),
                "foundCount", itemRepository.countByType("found"),
                "returnedCount", itemRepository.countByStatus("returned")
        );
    }
}
