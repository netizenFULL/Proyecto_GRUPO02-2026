package com.ferreteria.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Cliente;
import com.ferreteria.entity.ConsultaIa;

public interface ConsultaIaRepository extends JpaRepository<ConsultaIa, Long> {
	List<ConsultaIa> findByClienteOrderByFechaConsultaDesc(Cliente cliente);
}
