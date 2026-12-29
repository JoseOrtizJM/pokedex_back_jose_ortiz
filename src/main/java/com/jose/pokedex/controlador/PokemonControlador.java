package com.jose.pokedex.controlador;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import com.jose.pokedex.dto.NivelPeticion;
import com.jose.pokedex.dto.PokemonPeticion;
import com.jose.pokedex.dto.PokemonRespuesta;
import com.jose.pokedex.servicio.PokemonServicio;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/api/pokemon")
public class PokemonControlador {

    private final PokemonServicio pokemonServicio;

    public PokemonControlador(PokemonServicio pokemonServicio) {
        this.pokemonServicio = pokemonServicio;
    }

    @GetMapping
    public List<PokemonRespuesta> listar() {
        return pokemonServicio.listar();
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public PokemonRespuesta registrar(@Valid @RequestBody PokemonPeticion datos) {
        return pokemonServicio.registrar(datos);
    }

    @PatchMapping("/{id}/nivel")
    public PokemonRespuesta editarNivel(
            @PathVariable("id") Long id, @Valid @RequestBody NivelPeticion datos) {
        return pokemonServicio.editarNivel(id, datos.nivel());
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void eliminar(@PathVariable("id") Long id) {
        pokemonServicio.eliminar(id);
    }
}
