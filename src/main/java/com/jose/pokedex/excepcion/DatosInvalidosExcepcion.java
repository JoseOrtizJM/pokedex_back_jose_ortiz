package com.jose.pokedex.excepcion;

public class DatosInvalidosExcepcion extends RuntimeException {

    public DatosInvalidosExcepcion(String mensaje) {
        super(mensaje);
    }
}
