
package com.kodewala.user.controller;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.kodewala.user.service.PasswordService;

@Controller
public class PasswordController
{

	private static final Logger logger = LogManager.getLogger(PasswordController.class);

	@Autowired
	private PasswordService passwordService;

	// 1. Open Forgot Password page
	@GetMapping("/forgot-password")
	public String showForgotPasswordPage() {

		return "forgot-password";
	}

	// 2. Submit registered email
	@PostMapping("/forgot-password")
	public String forgotPassword(@RequestParam("email") String email, Model model) {

		try
		{

			String resetToken = passwordService.generateResetToken(email);

			model.addAttribute("message", "If your account exists, reset instructions will be sent.");

			// Local testing only: production mein email bhejna hai.
			if (resetToken != null)
			{
				model.addAttribute("resetLink", "/reset-password?token=" + resetToken);
			}

			return "forgot-password";

		} catch (Exception e)
		{

			logger.error("Forgot password request failed", e);

			model.addAttribute("error", "Unable to process request. Please try again.");

			return "forgot-password";
		}
	}

	// 3. Open Reset Password page
	@GetMapping("/reset-password")
	public String showResetPasswordPage(@RequestParam("token") String token, Model model) {

		model.addAttribute("token", token);

		return "reset-password";
	}

	// 4. Submit new password
	@PostMapping("/reset-password")
	public String resetPassword(@RequestParam("token") String token, @RequestParam("newPassword") String newPassword,
			@RequestParam("confirmPassword") String confirmPassword, Model model) {

		try
		{

			if (!newPassword.equals(confirmPassword))
			{

				model.addAttribute("error", "New password and confirm password do not match.");

				model.addAttribute("token", token);

				return "reset-password";
			}

			passwordService.resetPassword(token, newPassword);

			model.addAttribute("message", "Password reset successfully. Please login.");

			return "login";

		} catch (Exception e)
		{

			logger.error("Password reset failed", e);

			model.addAttribute("error", "Reset link is invalid or expired.");

			model.addAttribute("token", token);

			return "reset-password";
		}
	}
}
