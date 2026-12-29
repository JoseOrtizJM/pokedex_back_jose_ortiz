package com.jose.pokedex.dto;

import java.time.LocalDate;
import java.util.List;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.PastOrPresent;
import jakarta.validation.constraints.Size;

public record PokemonPeticion(
        @NotBlank(message = "El nombre es obligatorio")
        @Size(max = 100, message = "El nombre no puede pasar de 100 caracteres")
        String nombre,

        @NotEmpty(message = "Debe tener al menos un tipo")
        List<@NotNull(message = "El tipo no puede ser nulo") Long> tipoIds,

        @NotNull(message = "El nivel es obligatorio")
        @Min(value = 1, message = "El nivel mínimo es 1")
        @Max(value = 100, message = "El nivel máximo es 100")
        Integer nivel,

        @NotNull(message = "El HP es obligatorio")
        @Min(value = 1, message = "El HP mínimo es 1")
        @Max(value = 255, message = "El HP máximo es 255")
        Integer hp,

        @PastOrPresent(message = "La fecha de captura no puede ser futura")
        LocalDate fechaCaptura,

        @Min(value = 1, message = "El número de Pokédex mínimo es 1")
        @Max(value = 1025, message = "El número de Pokédex máximo es 1025")
        Integer numeroPokedex,

        @NotNull(message = "El entrenador es obligatorio")
        Long entrenadorId) {
}
