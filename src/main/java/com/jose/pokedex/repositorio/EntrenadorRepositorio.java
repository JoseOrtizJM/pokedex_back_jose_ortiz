package com.jose.pokedex.repositorio;

import org.springframework.data.jpa.repository.JpaRepository;

import com.jose.pokedex.modelo.Entrenador;

public interface EntrenadorRepositorio extends JpaRepository<Entrenador, Long> {
}
