package com.ferreteria.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Cliente;
import com.ferreteria.entity.Pedido;

public interface PedidoRepository extends JpaRepository<Pedido, Long> {
	List<Pedido> findByClienteOrderByFechaPedidoDesc(Cliente cliente);

	List<Pedido> findAllByOrderByFechaPedidoDesc();
}
