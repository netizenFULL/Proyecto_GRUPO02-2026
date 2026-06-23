package com.ferreteria.service;

import java.time.LocalDateTime;

import org.springframework.stereotype.Service;

import com.ferreteria.entity.Auditoria;
import com.ferreteria.repository.AuditoriaRepository;

@Service
public class AuditoriaService {

	private final AuditoriaRepository auditoriaRepository;

	public AuditoriaService(AuditoriaRepository auditoriaRepository) {
		this.auditoriaRepository = auditoriaRepository;
	}

	public void registrar(String accion, String entidad) {
		Auditoria auditoria = new Auditoria();
		auditoria.setAccion(accion);
		auditoria.setEntidad(entidad);
		auditoria.setFecha(LocalDateTime.now());
		auditoriaRepository.save(auditoria);
	}
}
