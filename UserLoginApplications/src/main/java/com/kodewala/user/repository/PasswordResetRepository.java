
package com.kodewala.user.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.kodewala.user.model.PasswordResetToken;

public interface PasswordResetRepository
        extends JpaRepository<PasswordResetToken, Long> {

    Optional<PasswordResetToken> findByToken(String token);

    long deleteByUser_IdAndUsedFalse(Long userId);
}
