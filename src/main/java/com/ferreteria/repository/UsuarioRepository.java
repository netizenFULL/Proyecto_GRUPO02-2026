package com.ferreteria.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Usuario;

public interface UsuarioRepository extends JpaRepository<Usuario, Long> {
	Optional<Usuario> findByUsername(String username);
	Optional<Usuario> findByUsernameIgnoreCase(String username);
	Optional<Usuario> findByEmail(String email);
	Optional<Usuario> findByEmailIgnoreCase(String email);
	Optional<Usuario> findByGoogleId(String googleId);
	boolean existsByUsername(String username);
	boolean existsByUsernameIgnoreCase(String username);
	boolean existsByEmail(String email);
	boolean existsByEmailIgnoreCase(String email);
}
