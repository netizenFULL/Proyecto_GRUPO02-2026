package com.ferreteria.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Pedido;
import com.ferreteria.entity.PedidoDetalle;

public interface PedidoDetalleRepository extends JpaRepository<PedidoDetalle, Long> {
	List<PedidoDetalle> findByPedido(Pedido pedido);
}
