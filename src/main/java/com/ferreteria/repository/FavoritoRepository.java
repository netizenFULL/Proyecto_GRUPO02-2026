package com.ferreteria.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ferreteria.entity.Cliente;
import com.ferreteria.entity.Favorito;
import com.ferreteria.entity.FavoritoId;

public interface FavoritoRepository extends JpaRepository<Favorito, FavoritoId> {
	List<Favorito> findByCliente(Cliente cliente);
}
