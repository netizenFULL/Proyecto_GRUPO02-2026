package com.ferreteria.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Proveedor;

public interface ProveedorRepository extends JpaRepository<Proveedor, Long> {
}
