package com.ferreteria.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Auditoria;

public interface AuditoriaRepository extends JpaRepository<Auditoria, Long> {
}
