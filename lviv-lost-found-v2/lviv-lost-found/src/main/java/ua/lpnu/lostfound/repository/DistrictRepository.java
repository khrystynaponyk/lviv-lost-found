package ua.lpnu.lostfound.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import ua.lpnu.lostfound.model.District;

public interface DistrictRepository extends JpaRepository<District, Integer> {
}
