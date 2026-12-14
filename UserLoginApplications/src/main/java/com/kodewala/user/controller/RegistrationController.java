
package com.kodewala.user.controller;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ModelAttribute;

import com.kodewala.user.model.User;
import com.kodewala.user.service.UserService;

@Controller
public class RegistrationController
{

	private static final Logger logger = LogManager.getLogger(RegistrationController.class);

	@Autowired
	private UserService userService;

	// Open registration page
	@GetMapping("/register")
	public String showRegistrationPage(Model model) {

		model.addAttribute("user", new User());

		return "register";
	}

	// Process registration form
	@PostMapping("/register")
	public String registerUser(@ModelAttribute("user") User user, Model model) {

		try
		{

			// Call service class
			String temporaryPassword = userService.registerUser(user);

			model.addAttribute("userId", user.getUserId());
			model.addAttribute("temporaryPassword", temporaryPassword);
			model.addAttribute("message", "Registration successful!");

			logger.info("Registration completed for User ID: {}", user.getUserId());

			return "registration-success";

		} catch (IllegalArgumentException e)
		{

			model.addAttribute("error", e.getMessage());

			return "register";

		} catch (Exception e)
		{

			logger.error("Registration failed", e);

			model.addAttribute("error", "Registration failed. Please try again.");

			return "register";
		}
	}
}
