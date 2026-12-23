package ua.lpnu.lostfound.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import ua.lpnu.lostfound.model.Item;
import java.util.List;

public interface ItemRepository extends JpaRepository<Item, Integer> {

    @Query("SELECT i FROM Item i WHERE " +
           "(:type IS NULL OR :type = '' OR i.type = :type) AND " +
           "(:categoryId IS NULL OR i.category.id = :categoryId) AND " +
           "(:districtId IS NULL OR i.district.id = :districtId) AND " +
           "(:status IS NULL OR :status = '' OR i.status = :status) AND " +
           "(:keyword IS NULL OR :keyword = '' OR LOWER(i.title) LIKE LOWER(CONCAT('%', :keyword, '%')) " +
           "OR LOWER(i.description) LIKE LOWER(CONCAT('%', :keyword, '%'))) " +
           "ORDER BY i.createdAt DESC, i.id DESC")
    List<Item> searchItems(@Param("type") String type,
                           @Param("categoryId") Integer categoryId,
                           @Param("districtId") Integer districtId,
                           @Param("status") String status,
                           @Param("keyword") String keyword);

    long countByType(String type);
    long countByStatus(String status);
}
