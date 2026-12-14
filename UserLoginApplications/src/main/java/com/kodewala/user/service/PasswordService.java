
package com.kodewala.user.service;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.time.LocalDateTime;
import java.util.Base64;
import java.util.HexFormat;
import java.util.Optional;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.kodewala.user.model.User;
import com.kodewala.user.model.PasswordResetToken;

import com.kodewala.user.repository.UserRepository;
import com.kodewala.user.repository.PasswordResetRepository;

@Service
public class PasswordService
{

	private static final Logger logger = LogManager.getLogger(PasswordService.class);

	@Autowired
	private UserRepository userRepository;

	@Autowired
	private PasswordResetRepository passwordResetRepository;

	@Autowired
	private PasswordEncoder passwordEncoder;

	private final SecureRandom secureRandom = new SecureRandom();

	// 1. Generate password reset token
	@Transactional
	public String generateResetToken(String email) {

		Optional<User> optionalUser = userRepository.findByEmail(email);

		if (!optionalUser.isPresent())
		{

			logger.info("Password reset requested for an unknown account");

			return null;
		}

		User user = optionalUser.get();

		// Delete old unused reset tokens
		passwordResetRepository.deleteByUser_IdAndUsedFalse(user.getId());

		// Generate secure random token
		byte[] randomBytes = new byte[32];

		secureRandom.nextBytes(randomBytes);

		String rawToken = Base64.getUrlEncoder().withoutPadding().encodeToString(randomBytes);

		// Store only SHA-256 hash in database
		String hashedToken = hashToken(rawToken);

		PasswordResetToken resetToken = new PasswordResetToken();

		resetToken.setToken(hashedToken);
		resetToken.setUser(user);
		resetToken.setExpiryTime(LocalDateTime.now().plusMinutes(15));
		resetToken.setUsed(false);

		passwordResetRepository.save(resetToken);

		logger.info("Password reset token generated successfully");

		// Raw token is returned only for local testing.
		return rawToken;
	}

	// 2. Validate token and update password
	@Transactional
	public void resetPassword(String rawToken, String newPassword) {

		if (rawToken == null || rawToken.isBlank())
		{
			throw new IllegalArgumentException("Invalid reset token");
		}

		if (newPassword == null || newPassword.length() < 8)
		{
			throw new IllegalArgumentException("Password must contain at least 8 characters");
		}

		// Hash incoming token before database lookup
		String hashedToken = hashToken(rawToken);

		Optional<PasswordResetToken> optionalToken = passwordResetRepository.findByToken(hashedToken);

		if (!optionalToken.isPresent())
		{
			throw new IllegalArgumentException("Invalid reset token");
		}

		PasswordResetToken resetToken = optionalToken.get();

		// Check token already used
		if (resetToken.isUsed())
		{
			throw new IllegalArgumentException("Token already used");
		}

		// Check token expiry
		if (resetToken.getExpiryTime().isBefore(LocalDateTime.now()))
		{
			throw new IllegalArgumentException("Token expired");
		}

		User user = resetToken.getUser();

		// BCrypt encode new password
		String encodedPassword = passwordEncoder.encode(newPassword);

		user.setPassword(encodedPassword);

		userRepository.save(user);

		// Mark token as used
		resetToken.setUsed(true);

		passwordResetRepository.save(resetToken);

		logger.info("Password reset completed successfully");
	}

	// 3. SHA-256 token hashing
	private String hashToken(String token) {

		try
		{

			MessageDigest digest = MessageDigest.getInstance("SHA-256");

			byte[] hashBytes = digest.digest(token.getBytes(StandardCharsets.UTF_8));

			return HexFormat.of().formatHex(hashBytes);

		} catch (Exception e)
		{

			throw new IllegalStateException("Unable to hash reset token", e);
		}
	}
}
