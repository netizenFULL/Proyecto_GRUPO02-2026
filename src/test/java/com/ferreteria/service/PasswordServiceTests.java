package com.ferreteria.service;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.Test;

class PasswordServiceTests {

	private final PasswordService passwordService = new PasswordService();

	@Test
	void aceptaPasswordEncriptadoConBCrypt() {
		String hash = passwordService.encriptar("ClaveSegura123");

		assertTrue(passwordService.coincide("ClaveSegura123", hash));
		assertFalse(passwordService.coincide("otra", hash));
	}

	@Test
	void aceptaTextoPlanoSoloSiCoincideExactamente() {
		assertTrue(passwordService.coincide("123456", "123456"));
		assertFalse(passwordService.coincide("123456", "clave_real_distinta"));
	}

	@Test
	void aceptaClaveDemoSoloParaPlaceholdersDeSemilla() {
		assertTrue(passwordService.coincide("123456", "hash_jose"));
		assertTrue(passwordService.coincide("123456", "$2a$10$pendiente"));
		assertFalse(passwordService.coincide("123456", "$2a$10$clave_antigua_mal_guardada"));
	}
}
