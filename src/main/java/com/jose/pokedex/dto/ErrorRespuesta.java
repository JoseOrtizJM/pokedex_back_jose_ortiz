package com.jose.pokedex.dto;

import java.util.Map;

public record ErrorRespuesta(int status, String mensaje, Map<String, String> errores) {
}
