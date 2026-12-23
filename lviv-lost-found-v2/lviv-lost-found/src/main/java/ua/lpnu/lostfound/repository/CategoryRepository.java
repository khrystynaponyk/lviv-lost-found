package ua.lpnu.lostfound.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import ua.lpnu.lostfound.model.Category;

public interface CategoryRepository extends JpaRepository<Category, Integer> {
}
