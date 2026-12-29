package com.jose.pokedex.controlador;

import java.util.List;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.jose.pokedex.dto.TipoRespuesta;
import com.jose.pokedex.servicio.PokemonServicio;

@RestController
@RequestMapping("/api/tipos")
public class TipoControlador {

    private final PokemonServicio pokemonServicio;

    public TipoControlador(PokemonServicio pokemonServicio) {
        this.pokemonServicio = pokemonServicio;
    }

    @GetMapping
    public List<TipoRespuesta> listar() {
        return pokemonServicio.listarTipos();
    }
}
