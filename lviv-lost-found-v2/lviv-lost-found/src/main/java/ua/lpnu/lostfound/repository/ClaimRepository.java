package ua.lpnu.lostfound.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import ua.lpnu.lostfound.model.Claim;
import java.util.List;

public interface ClaimRepository extends JpaRepository<Claim, Integer> {
    List<Claim> findByItemIdOrderByCreatedAtDesc(Integer itemId);
}
