package com.ferreteria.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Marca;

public interface MarcaRepository extends JpaRepository<Marca, Long> {
}
