CREATE TABLE entrenador (
    id BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE tipo (
    id BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE pokemon (
    id BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    nivel INTEGER NOT NULL CHECK (nivel BETWEEN 1 AND 100),
    hp INTEGER NOT NULL DEFAULT 50 CHECK (hp BETWEEN 1 AND 255),
    fecha_captura DATE,
    entrenador_id BIGINT NOT NULL REFERENCES entrenador(id)
);

CREATE TABLE pokemon_tipo (
    pokemon_id BIGINT NOT NULL REFERENCES pokemon(id) ON DELETE CASCADE,
    tipo_id BIGINT NOT NULL REFERENCES tipo(id),
    PRIMARY KEY (pokemon_id, tipo_id)
);

CREATE TABLE tipo_debilidad (
    tipo_id BIGINT NOT NULL REFERENCES tipo(id),
    debil_ante_id BIGINT NOT NULL REFERENCES tipo(id),
    PRIMARY KEY (tipo_id, debil_ante_id)
);