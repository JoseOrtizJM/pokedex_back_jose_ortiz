package com.jose.pokedex.controlador;

import java.util.List;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.jose.pokedex.dto.EntrenadorRespuesta;
import com.jose.pokedex.servicio.PokemonServicio;

@RestController
@RequestMapping("/api/entrenadores")
public class EntrenadorControlador {

    private final PokemonServicio pokemonServicio;

    public EntrenadorControlador(PokemonServicio pokemonServicio) {
        this.pokemonServicio = pokemonServicio;
    }

    @GetMapping
    public List<EntrenadorRespuesta> listar() {
        return pokemonServicio.listarEntrenadores();
    }
}
