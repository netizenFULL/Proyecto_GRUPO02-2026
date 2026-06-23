package com.ferreteria.service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ferreteria.entity.Cliente;
import com.ferreteria.entity.DetalleVenta;
import com.ferreteria.entity.Producto;
import com.ferreteria.entity.Usuario;
import com.ferreteria.entity.Venta;
import com.ferreteria.repository.ClienteRepository;
import com.ferreteria.repository.DetalleVentaRepository;
import com.ferreteria.repository.ProductoRepository;
import com.ferreteria.repository.UsuarioRepository;
import com.ferreteria.repository.VentaRepository;

@Service
public class VentaService {

	private static final BigDecimal IGV = new BigDecimal("0.18");

	private final VentaRepository ventaRepository;
	private final DetalleVentaRepository detalleVentaRepository;
	private final ClienteRepository clienteRepository;
	private final UsuarioRepository usuarioRepository;
	private final ProductoRepository productoRepository;
	private final InventarioService inventarioService;

	public VentaService(VentaRepository ventaRepository, DetalleVentaRepository detalleVentaRepository,
			ClienteRepository clienteRepository, UsuarioRepository usuarioRepository,
			ProductoRepository productoRepository, InventarioService inventarioService) {
		this.ventaRepository = ventaRepository;
		this.detalleVentaRepository = detalleVentaRepository;
		this.clienteRepository = clienteRepository;
		this.usuarioRepository = usuarioRepository;
		this.productoRepository = productoRepository;
		this.inventarioService = inventarioService;
	}

	@Transactional
	public void registrar(Long idCliente, Long idUsuario, Long idProducto, Integer cantidad) {
		Cliente cliente = clienteRepository.findById(idCliente).orElseThrow();
		Usuario usuario = usuarioRepository.findById(idUsuario).orElse(null);
		Producto producto = productoRepository.findById(idProducto).orElseThrow();
		int unidades = cantidad == null ? 0 : cantidad;

		if (producto.getStockActual() == null || producto.getStockActual() < unidades) {
			throw new IllegalArgumentException("No se puede vender porque el stock es insuficiente");
		}

		BigDecimal subtotal = producto.getPrecio().multiply(BigDecimal.valueOf(unidades)).setScale(2,
				RoundingMode.HALF_UP);
		BigDecimal igv = subtotal.multiply(IGV).setScale(2, RoundingMode.HALF_UP);

		Venta venta = new Venta();
		venta.setCliente(cliente);
		venta.setUsuario(usuario);
		venta.setFechaVenta(LocalDateTime.now());
		venta.setSubtotal(subtotal);
		venta.setIgv(igv);
		venta.setTotal(subtotal.add(igv));
		ventaRepository.save(venta);

		DetalleVenta detalle = new DetalleVenta();
		detalle.setVenta(venta);
		detalle.setProducto(producto);
		detalle.setCantidad(unidades);
		detalle.setPrecioUnitario(producto.getPrecio());
		detalleVentaRepository.save(detalle);

		inventarioService.registrarMovimiento(producto.getIdProducto(), "SALIDA", unidades,
				"Venta registrada al cliente " + cliente.getNombres());
	}
}
