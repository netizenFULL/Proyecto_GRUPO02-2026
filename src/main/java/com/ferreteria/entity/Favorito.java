package com.ferreteria.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.IdClass;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

@Entity
@Table(name = "favoritos")
@IdClass(FavoritoId.class)
public class Favorito {

	@Id
	@ManyToOne
	@JoinColumn(name = "id_cliente")
	private Cliente cliente;

	@Id
	@ManyToOne
	@JoinColumn(name = "id_producto")
	private Producto producto;

	public Cliente getCliente() {
		return cliente;
	}

	public void setCliente(Cliente cliente) {
		this.cliente = cliente;
	}

	public Producto getProducto() {
		return producto;
	}

	public void setProducto(Producto producto) {
		this.producto = producto;
	}
}
