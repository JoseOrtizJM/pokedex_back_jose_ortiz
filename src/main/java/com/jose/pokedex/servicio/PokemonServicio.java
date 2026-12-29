package com.jose.pokedex.servicio;

import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.jose.pokedex.dto.EntrenadorRespuesta;
import com.jose.pokedex.dto.PokemonPeticion;
import com.jose.pokedex.dto.PokemonRespuesta;
import com.jose.pokedex.dto.TipoRespuesta;
import com.jose.pokedex.excepcion.DatosInvalidosExcepcion;
import com.jose.pokedex.excepcion.RecursoNoEncontradoExcepcion;
import com.jose.pokedex.modelo.Entrenador;
import com.jose.pokedex.modelo.Pokemon;
import com.jose.pokedex.modelo.Tipo;
import com.jose.pokedex.repositorio.EntrenadorRepositorio;
import com.jose.pokedex.repositorio.PokemonRepositorio;
import com.jose.pokedex.repositorio.TipoRepositorio;

@Service
@Transactional(readOnly = true)
public class PokemonServicio {

    private final PokemonRepositorio pokemonRepositorio;
    private final EntrenadorRepositorio entrenadorRepositorio;
    private final TipoRepositorio tipoRepositorio;

    public PokemonServicio(
            PokemonRepositorio pokemonRepositorio,
            EntrenadorRepositorio entrenadorRepositorio,
            TipoRepositorio tipoRepositorio) {
        this.pokemonRepositorio = pokemonRepositorio;
        this.entrenadorRepositorio = entrenadorRepositorio;
        this.tipoRepositorio = tipoRepositorio;
    }

    public List<PokemonRespuesta> listar() {
        return pokemonRepositorio.listarConDetalle().stream()
                .map(PokemonRespuesta::desde)
                .toList();
    }

    public List<EntrenadorRespuesta> listarEntrenadores() {
        return entrenadorRepositorio.findAll(Sort.by("id")).stream()
                .map(EntrenadorRespuesta::desde)
                .toList();
    }

    public List<TipoRespuesta> listarTipos() {
        return tipoRepositorio.findAll(Sort.by("id")).stream()
                .map(TipoRespuesta::desde)
                .toList();
    }

    @Transactional
    public PokemonRespuesta registrar(PokemonPeticion datos) {
        Entrenador entrenador = entrenadorRepositorio.findById(datos.entrenadorId())
                .orElseThrow(() -> new DatosInvalidosExcepcion(
                        "No existe el entrenador con id " + datos.entrenadorId()));

        Pokemon pokemon = new Pokemon();
        pokemon.setNombre(datos.nombre().trim());
        pokemon.setNivel(datos.nivel());
        pokemon.setHp(datos.hp());
        pokemon.setFechaCaptura(datos.fechaCaptura());
        pokemon.setNumeroPokedex(datos.numeroPokedex());
        pokemon.setEntrenador(entrenador);
        pokemon.setTipos(buscarTipos(datos.tipoIds()));

        return PokemonRespuesta.desde(pokemonRepositorio.save(pokemon));
    }

    @Transactional
    public PokemonRespuesta editarNivel(Long id, Integer nivel) {
        Pokemon pokemon = buscarPokemon(id);
        pokemon.setNivel(nivel);
        return PokemonRespuesta.desde(pokemon);
    }

    @Transactional
    public void eliminar(Long id) {
        pokemonRepositorio.delete(buscarPokemon(id));
    }

    private Pokemon buscarPokemon(Long id) {
        return pokemonRepositorio.findById(id)
                .orElseThrow(() -> new RecursoNoEncontradoExcepcion(
                        "No existe el Pokémon con id " + id));
    }

    private Set<Tipo> buscarTipos(List<Long> ids) {
        Set<Long> idsUnicos = new LinkedHashSet<>(ids);
        List<Tipo> tipos = tipoRepositorio.findAllById(idsUnicos);
        if (tipos.size() != idsUnicos.size()) {
            throw new DatosInvalidosExcepcion("Uno o más tipos no existen");
        }
        return new LinkedHashSet<>(tipos);
    }
}
