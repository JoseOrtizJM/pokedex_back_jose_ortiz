package com.jose.pokedex.dto;

import com.jose.pokedex.modelo.Entrenador;

public record EntrenadorRespuesta(Long id, String nombre, String sprite) {

    public static EntrenadorRespuesta desde(Entrenador entrenador) {
        return new EntrenadorRespuesta(
                entrenador.getId(), entrenador.getNombre(), entrenador.getSprite());
    }
}
