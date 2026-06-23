package com.ferreteria.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.DetalleVenta;

public interface DetalleVentaRepository extends JpaRepository<DetalleVenta, Long> {
}
