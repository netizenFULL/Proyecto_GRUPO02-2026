package com.ferreteria.controller;

import java.math.BigDecimal;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.ferreteria.repository.ClienteRepository;
import com.ferreteria.repository.CompraRepository;
import com.ferreteria.repository.DetalleCompraRepository;
import com.ferreteria.repository.DetalleVentaRepository;
import com.ferreteria.repository.MovimientoInventarioRepository;
import com.ferreteria.repository.ProductoRepository;
import com.ferreteria.repository.ProveedorRepository;
import com.ferreteria.repository.UsuarioRepository;
import com.ferreteria.repository.VentaRepository;
import com.ferreteria.service.CompraService;
import com.ferreteria.service.InventarioService;
import com.ferreteria.service.VentaService;

@Controller
@RequestMapping("/operaciones")
public class OperacionController {

	private final CompraService compraService;
	private final VentaService ventaService;
	private final InventarioService inventarioService;
	private final CompraRepository compraRepository;
	private final DetalleCompraRepository detalleCompraRepository;
	private final VentaRepository ventaRepository;
	private final DetalleVentaRepository detalleVentaRepository;
	private final MovimientoInventarioRepository movimientoRepository;
	private final ProveedorRepository proveedorRepository;
	private final ProductoRepository productoRepository;
	private final ClienteRepository clienteRepository;
	private final UsuarioRepository usuarioRepository;

	public OperacionController(CompraService compraService, VentaService ventaService,
			InventarioService inventarioService, CompraRepository compraRepository,
			DetalleCompraRepository detalleCompraRepository, VentaRepository ventaRepository,
			DetalleVentaRepository detalleVentaRepository, MovimientoInventarioRepository movimientoRepository,
			ProveedorRepository proveedorRepository, ProductoRepository productoRepository,
			ClienteRepository clienteRepository, UsuarioRepository usuarioRepository) {
		this.compraService = compraService;
		this.ventaService = ventaService;
		this.inventarioService = inventarioService;
		this.compraRepository = compraRepository;
		this.detalleCompraRepository = detalleCompraRepository;
		this.ventaRepository = ventaRepository;
		this.detalleVentaRepository = detalleVentaRepository;
		this.movimientoRepository = movimientoRepository;
		this.proveedorRepository = proveedorRepository;
		this.productoRepository = productoRepository;
		this.clienteRepository = clienteRepository;
		this.usuarioRepository = usuarioRepository;
	}

	@GetMapping("/compras")
	public String compras(Model model) {
		model.addAttribute("compras", compraRepository.findAll());
		model.addAttribute("detalles", detalleCompraRepository.findAll());
		model.addAttribute("proveedores", proveedorRepository.findAll());
		model.addAttribute("productos", productoRepository.findByActivoTrue());
		return "operaciones/compras";
	}

	@PostMapping("/compras/registrar")
	public String registrarCompra(@RequestParam Long idProveedor, @RequestParam Long idProducto,
			@RequestParam Integer cantidad, @RequestParam BigDecimal costoUnitario, RedirectAttributes redirect) {
		compraService.registrar(idProveedor, idProducto, cantidad, costoUnitario);
		redirect.addFlashAttribute("mensajeExito", "Compra registrada y stock actualizado");
		return "redirect:/operaciones/compras";
	}

	@GetMapping("/ventas")
	public String ventas(Model model) {
		model.addAttribute("ventas", ventaRepository.findAll());
		model.addAttribute("detalles", detalleVentaRepository.findAll());
		model.addAttribute("clientes", clienteRepository.findAll());
		model.addAttribute("usuarios", usuarioRepository.findAll());
		model.addAttribute("productos", productoRepository.findByActivoTrue());
		return "operaciones/ventas";
	}

	@PostMapping("/ventas/registrar")
	public String registrarVenta(@RequestParam Long idCliente, @RequestParam(required = false) Long idUsuario,
			@RequestParam Long idProducto, @RequestParam Integer cantidad, RedirectAttributes redirect) {
		try {
			ventaService.registrar(idCliente, idUsuario, idProducto, cantidad);
			redirect.addFlashAttribute("mensajeExito", "Venta registrada y stock descontado");
		} catch (IllegalArgumentException ex) {
			redirect.addFlashAttribute("error", ex.getMessage());
		}
		return "redirect:/operaciones/ventas";
	}

	@GetMapping("/inventario")
	public String inventario(Model model) {
		model.addAttribute("movimientos", movimientoRepository.findAll());
		model.addAttribute("productos", productoRepository.findAll());
		model.addAttribute("stockBajo", inventarioService.productosConStockBajo());
		return "operaciones/inventario";
	}

	@PostMapping("/inventario/movimiento")
	public String registrarMovimiento(@RequestParam Long idProducto, @RequestParam String tipoMovimiento,
			@RequestParam Integer cantidad, @RequestParam(required = false) String observacion,
			RedirectAttributes redirect) {
		try {
			inventarioService.registrarMovimiento(idProducto, tipoMovimiento, cantidad, observacion);
			redirect.addFlashAttribute("mensajeExito", "Movimiento registrado correctamente");
		} catch (IllegalArgumentException ex) {
			redirect.addFlashAttribute("error", ex.getMessage());
		}
		return "redirect:/operaciones/inventario";
	}
}
