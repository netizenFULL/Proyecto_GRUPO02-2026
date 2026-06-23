package com.ferreteria.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.MovimientoInventario;

public interface MovimientoInventarioRepository extends JpaRepository<MovimientoInventario, Long> {
}
