package com.ferreteria.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Pago;
import com.ferreteria.entity.Pedido;

public interface PagoRepository extends JpaRepository<Pago, Long> {
	Optional<Pago> findFirstByPedidoOrderByIdPagoDesc(Pedido pedido);
}
