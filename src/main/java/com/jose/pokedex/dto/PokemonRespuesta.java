package com.jose.pokedex.dto;

import java.time.LocalDate;
import java.util.List;

import com.jose.pokedex.modelo.Pokemon;

public record PokemonRespuesta(
        Long id,
        String nombre,
        Integer nivel,
        Integer hp,
        LocalDate fechaCaptura,
        Integer numeroPokedex,
        EntrenadorRespuesta entrenador,
        List<TipoRespuesta> tipos) {

    public static PokemonRespuesta desde(Pokemon pokemon) {
        return new PokemonRespuesta(
                pokemon.getId(),
                pokemon.getNombre(),
                pokemon.getNivel(),
                pokemon.getHp(),
                pokemon.getFechaCaptura(),
                pokemon.getNumeroPokedex(),
                EntrenadorRespuesta.desde(pokemon.getEntrenador()),
                pokemon.getTipos().stream().map(TipoRespuesta::desde).toList());
    }
}
