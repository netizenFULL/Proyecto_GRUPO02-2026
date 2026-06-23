package com.ferreteria.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Producto;
import com.ferreteria.entity.ProductoImagen;

public interface ProductoImagenRepository extends JpaRepository<ProductoImagen, Long> {
	List<ProductoImagen> findByProducto(Producto producto);

	Optional<ProductoImagen> findFirstByProductoOrderByIdImagenAsc(Producto producto);
}
