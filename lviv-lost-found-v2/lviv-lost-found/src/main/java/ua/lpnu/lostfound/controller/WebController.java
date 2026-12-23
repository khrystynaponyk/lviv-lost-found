package ua.lpnu.lostfound.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import ua.lpnu.lostfound.model.*;
import ua.lpnu.lostfound.repository.*;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Controller
public class WebController {

    private final ItemRepository itemRepository;
    private final CategoryRepository categoryRepository;
    private final DistrictRepository districtRepository;
    private final UserRepository userRepository;
    private final ClaimRepository claimRepository;

    public WebController(ItemRepository itemRepository,
                         CategoryRepository categoryRepository,
                         DistrictRepository districtRepository,
                         UserRepository userRepository,
                         ClaimRepository claimRepository) {
        this.itemRepository = itemRepository;
        this.categoryRepository = categoryRepository;
        this.districtRepository = districtRepository;
        this.userRepository = userRepository;
        this.claimRepository = claimRepository;
    }

    @GetMapping("/")
    public String index(@RequestParam(required = false) String type,
                        @RequestParam(required = false) Integer categoryId,
                        @RequestParam(required = false) Integer districtId,
                        @RequestParam(required = false) String status,
                        @RequestParam(required = false) String keyword,
                        Model model) {
        List<Item> items = itemRepository.searchItems(type, categoryId, districtId, status, keyword);

        model.addAttribute("items", items);
        model.addAttribute("categories", categoryRepository.findAll());
        model.addAttribute("districts", districtRepository.findAll());
        model.addAttribute("selectedType", type);
        model.addAttribute("selectedCategoryId", categoryId);
        model.addAttribute("selectedDistrictId", districtId);
        model.addAttribute("selectedStatus", status);
        model.addAttribute("keyword", keyword);

        model.addAttribute("totalLost", itemRepository.countByType("lost"));
        model.addAttribute("totalFound", itemRepository.countByType("found"));
        model.addAttribute("totalReturned", itemRepository.countByStatus("returned"));
        return "index";
    }

    @GetMapping("/items/new")
    public String newItemForm(Model model) {
        model.addAttribute("categories", categoryRepository.findAll());
        model.addAttribute("districts", districtRepository.findAll());
        model.addAttribute("users", userRepository.findAll());
        return "add-item";
    }

    @PostMapping("/items/new")
    public String createItem(@RequestParam String type,
                             @RequestParam String title,
                             @RequestParam Integer categoryId,
                             @RequestParam Integer districtId,
                             @RequestParam Integer userId,
                             @RequestParam String description,
                             @RequestParam String secretDetail,
                             @RequestParam String eventDate) {
        Item item = new Item();
        item.setType(type);
        item.setTitle(title);
        item.setDescription(description);
        item.setSecretDetail(secretDetail);
        item.setEventDate(LocalDate.parse(eventDate));
        item.setStatus("active");
        item.setCategory(categoryRepository.findById(categoryId).orElseThrow());
        item.setDistrict(districtRepository.findById(districtId).orElseThrow());
        item.setUser(userRepository.findById(userId).orElseThrow());

        itemRepository.save(item);
        return "redirect:/";
    }

    @GetMapping("/items/{id}")
    public String itemDetails(@PathVariable Integer id, Model model) {
        Item item = itemRepository.findById(id).orElseThrow();
        model.addAttribute("item", item);
        model.addAttribute("claims", claimRepository.findByItemIdOrderByCreatedAtDesc(id));
        model.addAttribute("users", userRepository.findAll());
        return "item-details";
    }

    @PostMapping("/items/{id}/claims")
    public String createClaim(@PathVariable Integer id,
                              @RequestParam Integer senderId,
                              @RequestParam String message,
                              @RequestParam String contactInfo) {
        Item item = itemRepository.findById(id).orElseThrow();
        User sender = userRepository.findById(senderId).orElseThrow();

        Claim claim = new Claim();
        claim.setItem(item);
        claim.setSender(sender);
        claim.setMessage(message);
        claim.setContactInfo(contactInfo);
        claim.setStatus("pending");
        claimRepository.save(claim);

        return "redirect:/items/" + id;
    }

    @PostMapping("/items/{id}/return")
    public String markAsReturned(@PathVariable Integer id) {
        Item item = itemRepository.findById(id).orElseThrow();
        item.setStatus("returned");
        itemRepository.save(item);
        return "redirect:/items/" + id;
    }

    @GetMapping("/reports")
    public String reports(@RequestParam(required = false) Integer itemId, Model model) {
        List<Item> allItems = itemRepository.findAll();
        Item selectedItem = (itemId != null)
                ? itemRepository.findById(itemId).orElse(allItems.isEmpty() ? null : allItems.get(0))
                : (allItems.isEmpty() ? null : allItems.get(0));

        model.addAttribute("allItems", allItems);
        model.addAttribute("selectedItem", selectedItem);
        model.addAttribute("totalLost", itemRepository.countByType("lost"));
        model.addAttribute("totalFound", itemRepository.countByType("found"));
        model.addAttribute("totalReturned", itemRepository.countByStatus("returned"));
        model.addAttribute("generatedAt", LocalDateTime.now());
        return "report";
    }
}
