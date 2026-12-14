
package com.kodewala.user.service;

import java.util.Optional;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.kodewala.user.generator.UserCredentialGenerator;
import com.kodewala.user.model.User;
import com.kodewala.user.repository.UserRepository;

@Service
public class UserService
{

	// Log4j2 Logger
	private static final Logger logger = LogManager.getLogger(UserService.class);

	@Autowired
	private UserRepository userRepository;

	@Autowired
	private PasswordEncoder passwordEncoder;

	// Register new user
	@Transactional
	public String registerUser(User user) {

		// Check whether email already exists
		if (userRepository.existsByEmail(user.getEmail()))
		{

			throw new IllegalArgumentException("Email is already registered");
		}

		// Generate unique User ID
		String userId;

		do
		{
			userId = UserCredentialGenerator.generateUserId();

		} while (userRepository.existsByUserId(userId));

		user.setUserId(userId);

		// Generate temporary password
		String temporaryPassword = UserCredentialGenerator.generatePassword();

		// Encode password using BCrypt
		String encodedPassword = passwordEncoder.encode(temporaryPassword);

		user.setPassword(encodedPassword);

		// Save user in database
		userRepository.save(user);

		logger.info("New user registered successfully. User ID: {}", userId);

		// Return temporary password only once
		return temporaryPassword;
	}

	// Login user
	public boolean login(String userId, String rawPassword) {

		Optional<User> optionalUser = userRepository.findByUserId(userId);

		if (!optionalUser.isPresent())
		{

			logger.warn("Login attempt with an unknown User ID");

			return false;
		}

		User user = optionalUser.get();

		// Compare entered password with BCrypt hash
		boolean passwordMatched = passwordEncoder.matches(rawPassword, user.getPassword());

		if (passwordMatched)
		{
			logger.info("User login successful. User ID: {}", userId);
		} else
		{
			logger.warn("Invalid password for User ID: {}", userId);
		}

		return passwordMatched;
	}
}
