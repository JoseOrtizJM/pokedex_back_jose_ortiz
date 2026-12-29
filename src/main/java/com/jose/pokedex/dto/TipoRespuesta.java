package com.jose.pokedex.dto;

import java.util.List;

import com.jose.pokedex.modelo.Tipo;

public record TipoRespuesta(Long id, String nombre, List<String> debilidades) {

    public static TipoRespuesta desde(Tipo tipo) {
        List<String> debilidades = tipo.getDebilidades().stream()
                .map(Tipo::getNombre)
                .toList();
        return new TipoRespuesta(tipo.getId(), tipo.getNombre(), debilidades);
    }
}
