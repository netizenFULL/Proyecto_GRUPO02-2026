package com.ferreteria.service;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ferreteria.entity.MovimientoInventario;
import com.ferreteria.entity.Producto;
import com.ferreteria.repository.MovimientoInventarioRepository;
import com.ferreteria.repository.ProductoRepository;

@Service
public class InventarioService {

	private final ProductoRepository productoRepository;
	private final MovimientoInventarioRepository movimientoRepository;
	private final AuditoriaService auditoriaService;

	public InventarioService(ProductoRepository productoRepository, MovimientoInventarioRepository movimientoRepository,
			AuditoriaService auditoriaService) {
		this.productoRepository = productoRepository;
		this.movimientoRepository = movimientoRepository;
		this.auditoriaService = auditoriaService;
	}

	@Transactional
	public void registrarMovimiento(Long idProducto, String tipo, Integer cantidad, String observacion) {
		Producto producto = productoRepository.findById(idProducto).orElseThrow();
		int stock = producto.getStockActual() == null ? 0 : producto.getStockActual();
		int valor = cantidad == null ? 0 : cantidad;

		if ("ENTRADA".equals(tipo) || "DEVOLUCION".equals(tipo)) {
			producto.setStockActual(stock + valor);
		} else if ("SALIDA".equals(tipo)) {
			if (stock < valor) {
				throw new IllegalArgumentException("Stock insuficiente para registrar la salida");
			}
			producto.setStockActual(stock - valor);
		} else if ("AJUSTE".equals(tipo)) {
			producto.setStockActual(valor);
		}

		MovimientoInventario movimiento = new MovimientoInventario();
		movimiento.setProducto(producto);
		movimiento.setTipoMovimiento(tipo);
		movimiento.setCantidad(valor);
		movimiento.setObservacion(observacion);
		movimiento.setFechaMovimiento(LocalDateTime.now());

		productoRepository.save(producto);
		movimientoRepository.save(movimiento);
		auditoriaService.registrar("Movimiento de inventario " + tipo, "Producto " + producto.getNombre());
	}

	public List<Producto> productosConStockBajo() {
		return productoRepository.findAll().stream().filter(p -> p.getStockActual() != null
				&& p.getStockMinimo() != null && p.getStockActual() <= p.getStockMinimo()).toList();
	}
}
