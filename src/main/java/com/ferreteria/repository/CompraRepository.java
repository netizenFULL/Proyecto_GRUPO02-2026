package com.ferreteria.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Compra;

public interface CompraRepository extends JpaRepository<Compra, Long> {
}
