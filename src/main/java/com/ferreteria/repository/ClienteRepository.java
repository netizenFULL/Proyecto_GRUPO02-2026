package com.ferreteria.repository;

import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Cliente;
import com.ferreteria.entity.Usuario;

public interface ClienteRepository extends JpaRepository<Cliente, Long> {
	Optional<Cliente> findByUsuario(Usuario usuario);
}
