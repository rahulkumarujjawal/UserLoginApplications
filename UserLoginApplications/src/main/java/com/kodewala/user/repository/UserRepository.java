
package com.kodewala.user.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.kodewala.user.model.User;

public interface UserRepository extends JpaRepository<User, Long>
{

	Optional<User> findByEmail(String email);

	Optional<User> findByUserId(String userId);

	boolean existsByEmail(String email);

	boolean existsByUserId(String userId);
}
