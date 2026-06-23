package com.ferreteria.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Rol;

public interface RolRepository extends JpaRepository<Rol, Long> {
	Rol findByNombre(String nombre);
}
