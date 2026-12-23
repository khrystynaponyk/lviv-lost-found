package ua.lpnu.lostfound.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import ua.lpnu.lostfound.model.User;

public interface UserRepository extends JpaRepository<User, Integer> {
}
