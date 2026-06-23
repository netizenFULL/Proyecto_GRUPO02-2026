package com.ferreteria.controller;

import java.math.BigDecimal;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.ferreteria.entity.Categoria;
import com.ferreteria.entity.Cliente;
import com.ferreteria.entity.Marca;
import com.ferreteria.entity.Producto;
import com.ferreteria.entity.Proveedor;
import com.ferreteria.entity.Rol;
import com.ferreteria.entity.Usuario;
import com.ferreteria.repository.AuditoriaRepository;
import com.ferreteria.repository.CategoriaRepository;
import com.ferreteria.repository.ClienteRepository;
import com.ferreteria.repository.MarcaRepository;
import com.ferreteria.repository.ProductoRepository;
import com.ferreteria.repository.ProveedorRepository;
import com.ferreteria.repository.RolRepository;
import com.ferreteria.repository.UsuarioRepository;
import com.ferreteria.service.AuditoriaService;
import com.ferreteria.service.PasswordService;
import com.ferreteria.service.ProductoImagenService;

@Controller
@RequestMapping("/admin")
public class AdminController {

	private final CategoriaRepository categoriaRepository;
	private final MarcaRepository marcaRepository;
	private final ProductoRepository productoRepository;
	private final ClienteRepository clienteRepository;
	private final ProveedorRepository proveedorRepository;
	private final UsuarioRepository usuarioRepository;
	private final RolRepository rolRepository;
	private final AuditoriaRepository auditoriaRepository;
	private final AuditoriaService auditoriaService;
	private final ProductoImagenService productoImagenService;
	private final PasswordService passwordService;

	public AdminController(CategoriaRepository categoriaRepository, MarcaRepository marcaRepository,
			ProductoRepository productoRepository, ClienteRepository clienteRepository,
			ProveedorRepository proveedorRepository, UsuarioRepository usuarioRepository, RolRepository rolRepository,
			AuditoriaRepository auditoriaRepository, AuditoriaService auditoriaService,
			ProductoImagenService productoImagenService, PasswordService passwordService) {
		this.categoriaRepository = categoriaRepository;
		this.marcaRepository = marcaRepository;
		this.productoRepository = productoRepository;
		this.clienteRepository = clienteRepository;
		this.proveedorRepository = proveedorRepository;
		this.usuarioRepository = usuarioRepository;
		this.rolRepository = rolRepository;
		this.auditoriaRepository = auditoriaRepository;
		this.auditoriaService = auditoriaService;
		this.productoImagenService = productoImagenService;
		this.passwordService = passwordService;
	}

	@GetMapping("/catalogo")
	public String catalogo(@RequestParam(defaultValue = "1") int pagina, Model model) {
		List<Producto> productosTodos = productoRepository.findAll().stream()
				.sorted(Comparator.comparing(Producto::getIdProducto).reversed())
				.toList();
		int tamanoPagina = 15;
		int totalPaginas = Math.max(1, (int) Math.ceil(productosTodos.size() / (double) tamanoPagina));
		int paginaActual = Math.max(1, Math.min(pagina, totalPaginas));
		int desde = (paginaActual - 1) * tamanoPagina;
		int hasta = Math.min(desde + tamanoPagina, productosTodos.size());
		List<Producto> productos = productosTodos.subList(desde, hasta);
		model.addAttribute("categorias", categoriaRepository.findAll());
		model.addAttribute("marcas", marcaRepository.findAll());
		model.addAttribute("productos", productos);
		model.addAttribute("imagenes", productoImagenService.imagenPrincipalPorProducto(productos));
		model.addAttribute("producto", new Producto());
		model.addAttribute("paginaActual", paginaActual);
		model.addAttribute("totalPaginas", totalPaginas);
		model.addAttribute("totalProductosAdmin", productosTodos.size());
		return "admin/catalogo";
	}

	@PostMapping("/categorias/guardar")
	public String guardarCategoria(Categoria categoria, RedirectAttributes redirect) {
		if (categoria.getActivo() == null) {
			categoria.setActivo(true);
		}
		categoriaRepository.save(categoria);
		auditoriaService.registrar("Guardo categoria", "Categoria");
		redirect.addFlashAttribute("mensajeExito", "Categoria guardada correctamente");
		return "redirect:/admin/catalogo";
	}

	@PostMapping("/marcas/guardar")
	public String guardarMarca(Marca marca, RedirectAttributes redirect) {
		if (marca.getActivo() == null) {
			marca.setActivo(true);
		}
		marcaRepository.save(marca);
		auditoriaService.registrar("Guardo marca", "Marca");
		redirect.addFlashAttribute("mensajeExito", "Marca guardada correctamente");
		return "redirect:/admin/catalogo";
	}

	@GetMapping("/marcas/eliminar/{id}")
	public String eliminarMarca(@PathVariable Long id, RedirectAttributes redirect) {
		try {
			Marca marca = marcaRepository.findById(id).orElseThrow();
			String nombre = marca.getNombre();
			marcaRepository.delete(marca);
			auditoriaService.registrar("Elimino marca", nombre);
			redirect.addFlashAttribute("mensajeExito", "Marca eliminada correctamente");
		} catch (Exception ex) {
			redirect.addFlashAttribute("error", "No se puede eliminar la marca porque esta asociada a productos");
		}
		return "redirect:/admin/catalogo";
	}

	@PostMapping("/productos/guardar")
	public String guardarProducto(@RequestParam(required = false) Long idProducto, @RequestParam String codigo,
			@RequestParam String nombre, @RequestParam(required = false) String descripcion,
			@RequestParam BigDecimal precio, @RequestParam Integer stockActual, @RequestParam Integer stockMinimo,
			@RequestParam Long idCategoria, @RequestParam Long idMarca,
			@RequestParam(required = false) String urlImagen, RedirectAttributes redirect) {
		Producto producto = idProducto == null ? new Producto()
				: productoRepository.findById(idProducto).orElse(new Producto());
		producto.setCodigo(codigo);
		producto.setNombre(nombre);
		producto.setDescripcion(descripcion);
		producto.setPrecio(precio);
		producto.setStockActual(stockActual);
		producto.setStockMinimo(stockMinimo);
		producto.setCategoria(categoriaRepository.findById(idCategoria).orElse(null));
		producto.setMarca(marcaRepository.findById(idMarca).orElse(null));
		producto.setActivo(true);
		productoRepository.save(producto);
		productoImagenService.guardarImagenPrincipal(producto, urlImagen);
		auditoriaService.registrar("Guardo producto", producto.getNombre());
		redirect.addFlashAttribute("mensajeExito", "Producto guardado correctamente");
		return "redirect:/admin/catalogo";
	}

	@GetMapping("/productos/desactivar/{id}")
	public String desactivarProducto(@PathVariable Long id, RedirectAttributes redirect) {
		Producto producto = productoRepository.findById(id).orElseThrow();
		producto.setActivo(false);
		productoRepository.save(producto);
		auditoriaService.registrar("Desactivo producto", producto.getNombre());
		redirect.addFlashAttribute("mensajeExito", "Producto desactivado correctamente");
		return "redirect:/admin/catalogo";
	}

	@GetMapping("/productos/activar/{id}")
	public String activarProducto(@PathVariable Long id, RedirectAttributes redirect) {
		Producto producto = productoRepository.findById(id).orElseThrow();
		producto.setActivo(true);
		productoRepository.save(producto);
		auditoriaService.registrar("Activo producto", producto.getNombre());
		redirect.addFlashAttribute("mensajeExito", "Producto activado correctamente");
		return "redirect:/admin/catalogo";
	}

	@GetMapping("/productos/eliminar/{id}")
	public String eliminarProducto(@PathVariable Long id, RedirectAttributes redirect) {
		try {
			Producto producto = productoRepository.findById(id).orElseThrow();
			String nombre = producto.getNombre();
			productoImagenService.eliminarImagenes(producto);
			productoRepository.delete(producto);
			auditoriaService.registrar("Elimino producto", nombre);
			redirect.addFlashAttribute("mensajeExito", "Producto eliminado correctamente");
		} catch (Exception ex) {
			redirect.addFlashAttribute("error", "No se puede eliminar el producto porque tiene movimientos asociados. Puedes desactivarlo.");
		}
		return "redirect:/admin/catalogo";
	}

	@GetMapping("/personas")
	public String personas(Model model) {
		model.addAttribute("clientes", clienteRepository.findAll());
		model.addAttribute("proveedores", proveedorRepository.findAll());
		model.addAttribute("usuarios", usuarioRepository.findAll());
		model.addAttribute("roles", rolRepository.findAll());
		return "admin/personas";
	}

	@PostMapping("/clientes/guardar")
	public String guardarCliente(Cliente cliente, RedirectAttributes redirect) {
		Cliente clienteGuardar = cliente;
		if (cliente.getIdCliente() != null) {
			Cliente existente = clienteRepository.findById(cliente.getIdCliente()).orElseThrow();
			existente.setNombres(cliente.getNombres());
			existente.setApellidos(cliente.getApellidos());
			existente.setDni(cliente.getDni());
			existente.setTelefono(cliente.getTelefono());
			existente.setDireccion(cliente.getDireccion());
			existente.setTipoDocumento(cliente.getTipoDocumento());
			existente.setNumeroDocumento(cliente.getNumeroDocumento());
			existente.setEmailFacturacion(cliente.getEmailFacturacion());
			existente.setRazonSocial(cliente.getRazonSocial());
			existente.setDireccionFiscal(cliente.getDireccionFiscal());
			clienteGuardar = existente;
		}
		clienteRepository.save(clienteGuardar);
		auditoriaService.registrar("Guardo cliente", clienteGuardar.getNombres());
		redirect.addFlashAttribute("mensajeExito", "Cliente guardado correctamente");
		return "redirect:/admin/personas";
	}

	@GetMapping("/clientes/eliminar/{id}")
	public String eliminarCliente(@PathVariable Long id, RedirectAttributes redirect) {
		try {
			Cliente cliente = clienteRepository.findById(id).orElseThrow();
			String nombre = cliente.getNombres();
			clienteRepository.delete(cliente);
			auditoriaService.registrar("Elimino cliente", nombre);
			redirect.addFlashAttribute("mensajeExito", "Cliente eliminado correctamente");
		} catch (Exception ex) {
			redirect.addFlashAttribute("error", "No se puede eliminar el cliente porque tiene ventas, pedidos o historial asociado.");
		}
		return "redirect:/admin/personas";
	}

	@PostMapping("/proveedores/guardar")
	public String guardarProveedor(Proveedor proveedor, RedirectAttributes redirect) {
		proveedorRepository.save(proveedor);
		auditoriaService.registrar("Guardo proveedor", proveedor.getRazonSocial());
		redirect.addFlashAttribute("mensajeExito", "Proveedor guardado correctamente");
		return "redirect:/admin/personas";
	}

	@GetMapping("/proveedores/eliminar/{id}")
	public String eliminarProveedor(@PathVariable Long id, RedirectAttributes redirect) {
		try {
			Proveedor proveedor = proveedorRepository.findById(id).orElseThrow();
			String razonSocial = proveedor.getRazonSocial();
			proveedorRepository.delete(proveedor);
			auditoriaService.registrar("Elimino proveedor", razonSocial);
			redirect.addFlashAttribute("mensajeExito", "Proveedor eliminado correctamente");
		} catch (Exception ex) {
			redirect.addFlashAttribute("error", "No se puede eliminar el proveedor porque tiene compras asociadas.");
		}
		return "redirect:/admin/personas";
	}

	@PostMapping("/usuarios/guardar")
	public String guardarUsuario(Usuario usuario, @RequestParam(required = false) Long idRol,
			RedirectAttributes redirect) {
		if (usuario.getPasswordHash() == null || usuario.getPasswordHash().isBlank()) {
			usuario.setPasswordHash("$2a$10$pendiente");
		} else if (!usuario.getPasswordHash().startsWith("$2a$") && !usuario.getPasswordHash().startsWith("$2b$")) {
			usuario.setPasswordHash(passwordService.encriptar(usuario.getPasswordHash()));
		}
		usuario.setActivo(usuario.getActivo() == null || usuario.getActivo());
		if (idRol != null) {
			Rol rol = rolRepository.findById(idRol).orElse(null);
			usuario.setRoles(new HashSet<>());
			if (rol != null) {
				usuario.getRoles().add(rol);
			}
		}
		usuarioRepository.save(usuario);
		auditoriaService.registrar("Guardo usuario", usuario.getUsername());
		redirect.addFlashAttribute("mensajeExito", "Usuario guardado correctamente");
		return "redirect:/admin/personas";
	}

	@GetMapping("/usuarios/desactivar/{id}")
	public String desactivarUsuario(@PathVariable Long id, RedirectAttributes redirect) {
		Usuario usuario = usuarioRepository.findById(id).orElseThrow();
		usuario.setActivo(false);
		usuarioRepository.save(usuario);
		redirect.addFlashAttribute("mensajeExito", "Usuario desactivado correctamente");
		return "redirect:/admin/personas";
	}

	@GetMapping("/usuarios/activar/{id}")
	public String activarUsuario(@PathVariable Long id, RedirectAttributes redirect) {
		Usuario usuario = usuarioRepository.findById(id).orElseThrow();
		usuario.setActivo(true);
		usuarioRepository.save(usuario);
		redirect.addFlashAttribute("mensajeExito", "Usuario activado correctamente");
		return "redirect:/admin/personas";
	}

	@GetMapping("/auditoria")
	public String auditoria(Model model) {
		model.addAttribute("auditorias", auditoriaRepository.findAll());
		return "admin/auditoria";
	}
}
