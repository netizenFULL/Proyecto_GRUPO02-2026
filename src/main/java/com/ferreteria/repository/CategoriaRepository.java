package com.ferreteria.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Categoria;

public interface CategoriaRepository extends JpaRepository<Categoria, Long> {
}
