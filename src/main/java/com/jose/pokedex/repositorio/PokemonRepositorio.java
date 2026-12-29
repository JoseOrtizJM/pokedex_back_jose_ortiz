package com.jose.pokedex.repositorio;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.jose.pokedex.modelo.Pokemon;

public interface PokemonRepositorio extends JpaRepository<Pokemon, Long> {

    // Trae entrenador y tipos en la misma consulta
    @Query("""
            select distinct p from Pokemon p
            join fetch p.entrenador
            left join fetch p.tipos
            order by p.id
            """)
    List<Pokemon> listarConDetalle();
}
