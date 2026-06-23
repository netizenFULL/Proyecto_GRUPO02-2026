package com.ferreteria.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Categoria;
import com.ferreteria.entity.Marca;
import com.ferreteria.entity.Producto;

public interface ProductoRepository extends JpaRepository<Producto, Long> {
	List<Producto> findByActivoTrue();

	List<Producto> findByNombreContainingIgnoreCaseOrDescripcionContainingIgnoreCase(String nombre, String descripcion);

	List<Producto> findByCategoriaAndActivoTrue(Categoria categoria);

	List<Producto> findByMarcaAndActivoTrue(Marca marca);

	List<Producto> findByStockActualLessThanEqual(Integer stockMinimo);
}
