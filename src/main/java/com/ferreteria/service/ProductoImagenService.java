package com.ferreteria.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ferreteria.entity.Producto;
import com.ferreteria.entity.ProductoImagen;
import com.ferreteria.repository.ProductoImagenRepository;

@Service
public class ProductoImagenService {

	private static final String IMAGEN_DEFAULT = "/img/products/producto-default.svg";

	private final ProductoImagenRepository productoImagenRepository;

	public ProductoImagenService(ProductoImagenRepository productoImagenRepository) {
		this.productoImagenRepository = productoImagenRepository;
	}

	public Map<Long, String> imagenPrincipalPorProducto(List<Producto> productos) {
		Map<Long, String> imagenes = new HashMap<>();
		for (Producto producto : productos) {
			imagenes.put(producto.getIdProducto(), imagenPrincipal(producto));
		}
		return imagenes;
	}

	public String imagenPrincipal(Producto producto) {
		if (producto == null || producto.getIdProducto() == null) {
			return IMAGEN_DEFAULT;
		}
		return productoImagenRepository.findFirstByProductoOrderByIdImagenAsc(producto)
				.map(ProductoImagen::getUrlImagen).filter(url -> !url.isBlank()).orElse(IMAGEN_DEFAULT);
	}

	@Transactional
	public void guardarImagenPrincipal(Producto producto, String urlImagen) {
		if (producto == null || urlImagen == null || urlImagen.isBlank()) {
			return;
		}
		ProductoImagen imagen = productoImagenRepository.findFirstByProductoOrderByIdImagenAsc(producto)
				.orElseGet(ProductoImagen::new);
		imagen.setProducto(producto);
		imagen.setUrlImagen(urlImagen.trim());
		productoImagenRepository.save(imagen);
	}

	@Transactional
	public void eliminarImagenes(Producto producto) {
		if (producto == null) {
			return;
		}
		productoImagenRepository.deleteAll(productoImagenRepository.findByProducto(producto));
	}
}
