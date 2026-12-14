
package com.kodewala.user.generator;

import java.security.SecureRandom;
import java.util.UUID;

public class UserCredentialGenerator
{

	private static final SecureRandom random = new SecureRandom();

	// Characters used for temporary password
	private static final String UPPERCASE = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";

	private static final String LOWERCASE = "abcdefghijklmnopqrstuvwxyz";

	private static final String NUMBERS = "0123456789";

	private static final String SPECIAL = "@#$!";

	private static final String ALL_CHARACTERS = UPPERCASE + LOWERCASE + NUMBERS + SPECIAL;

	// Generate unique User ID
	public static String generateUserId() {

		return "USER" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
	}

	// Generate temporary password
	public static String generatePassword() {

		StringBuilder password = new StringBuilder();

		// At least one uppercase character
		password.append(randomCharacter(UPPERCASE));

		// At least one lowercase character
		password.append(randomCharacter(LOWERCASE));

		// At least one number
		password.append(randomCharacter(NUMBERS));

		// At least one special character
		password.append(randomCharacter(SPECIAL));

		// Remaining 8 characters
		for (int i = 0; i < 8; i++)
		{

			password.append(randomCharacter(ALL_CHARACTERS));
		}

		// Shuffle password characters
		for (int i = password.length() - 1; i > 0; i--)
		{

			int j = random.nextInt(i + 1);

			char temp = password.charAt(i);

			password.setCharAt(i, password.charAt(j));

			password.setCharAt(j, temp);
		}

		return password.toString();
	}

	// Generate random character
	private static char randomCharacter(String characters) {

		int index = random.nextInt(characters.length());

		return characters.charAt(index);
	}
}
