package com.ferreteria.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Comprobante;
import com.ferreteria.entity.Pedido;

public interface ComprobanteRepository extends JpaRepository<Comprobante, Long> {
	Optional<Comprobante> findByPedido(Pedido pedido);

	Optional<Comprobante> findTopByTipoAndSerieOrderByCorrelativoDesc(String tipo, String serie);
}
