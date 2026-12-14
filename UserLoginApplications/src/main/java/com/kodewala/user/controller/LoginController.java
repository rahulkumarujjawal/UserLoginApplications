
package com.kodewala.user.controller;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import com.kodewala.user.service.UserService;

@Controller
public class LoginController
{

	private static final Logger logger = LogManager.getLogger(LoginController.class);

	@Autowired
	private UserService userService;

	// Open login page
	@GetMapping("/login")
	public String showLoginPage() {

		return "login";
	}

	// Process login
	@PostMapping("/login")
	public String loginUser(@RequestParam("userId") String userId, @RequestParam("password") String password,
			HttpServletRequest request, Model model) {

		boolean loginStatus = userService.login(userId, password);

		if (loginStatus)
		{

			HttpSession session = request.getSession();

			session.setAttribute("loggedInUser", userId);

			logger.info("User login successful: {}", userId);

			return "redirect:/home";

		} else
		{

			model.addAttribute("error", "Invalid User ID or Password");

			return "login";
		}
	}

	// Open home page
	@GetMapping("/home")
	public String showHomePage(HttpSession session) {

		if (session.getAttribute("loggedInUser") == null)
		{
			return "redirect:/login";
		}

		return "home";
	}

	// Logout
	@GetMapping("/logout")
	public String logout(HttpServletRequest request) {

		HttpSession session = request.getSession(false);

		if (session != null)
		{
			session.invalidate();
		}

		logger.info("User logged out");

		return "redirect:/login";
	}
}
