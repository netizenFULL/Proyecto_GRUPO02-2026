package com.ferreteria.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Venta;

public interface VentaRepository extends JpaRepository<Venta, Long> {
}
