package com.ferreteria.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Valoracion;

public interface ValoracionRepository extends JpaRepository<Valoracion, Long> {
}
