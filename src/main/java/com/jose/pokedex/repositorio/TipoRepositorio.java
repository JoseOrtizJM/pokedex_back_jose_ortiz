package com.jose.pokedex.repositorio;

import org.springframework.data.jpa.repository.JpaRepository;

import com.jose.pokedex.modelo.Tipo;

public interface TipoRepositorio extends JpaRepository<Tipo, Long> {
}
