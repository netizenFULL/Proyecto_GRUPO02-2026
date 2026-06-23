package com.ferreteria.service;

import java.math.BigDecimal;
import java.time.LocalDateTime;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ferreteria.entity.Compra;
import com.ferreteria.entity.DetalleCompra;
import com.ferreteria.entity.Producto;
import com.ferreteria.entity.Proveedor;
import com.ferreteria.repository.CompraRepository;
import com.ferreteria.repository.DetalleCompraRepository;
import com.ferreteria.repository.ProductoRepository;
import com.ferreteria.repository.ProveedorRepository;

@Service
public class CompraService {

	private final CompraRepository compraRepository;
	private final DetalleCompraRepository detalleCompraRepository;
	private final ProveedorRepository proveedorRepository;
	private final ProductoRepository productoRepository;
	private final InventarioService inventarioService;

	public CompraService(CompraRepository compraRepository, DetalleCompraRepository detalleCompraRepository,
			ProveedorRepository proveedorRepository, ProductoRepository productoRepository,
			InventarioService inventarioService) {
		this.compraRepository = compraRepository;
		this.detalleCompraRepository = detalleCompraRepository;
		this.proveedorRepository = proveedorRepository;
		this.productoRepository = productoRepository;
		this.inventarioService = inventarioService;
	}

	@Transactional
	public void registrar(Long idProveedor, Long idProducto, Integer cantidad, BigDecimal costoUnitario) {
		Proveedor proveedor = proveedorRepository.findById(idProveedor).orElseThrow();
		Producto producto = productoRepository.findById(idProducto).orElseThrow();
		int unidades = cantidad == null ? 0 : cantidad;
		BigDecimal costo = costoUnitario == null ? BigDecimal.ZERO : costoUnitario;

		Compra compra = new Compra();
		compra.setProveedor(proveedor);
		compra.setFechaCompra(LocalDateTime.now());
		compra.setTotal(costo.multiply(BigDecimal.valueOf(unidades)));
		compraRepository.save(compra);

		DetalleCompra detalle = new DetalleCompra();
		detalle.setCompra(compra);
		detalle.setProducto(producto);
		detalle.setCantidad(unidades);
		detalle.setCostoUnitario(costo);
		detalleCompraRepository.save(detalle);

		inventarioService.registrarMovimiento(producto.getIdProducto(), "ENTRADA", unidades,
				"Compra registrada al proveedor " + proveedor.getRazonSocial());
	}
}
