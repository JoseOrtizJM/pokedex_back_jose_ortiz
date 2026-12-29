-- Nombre del sprite de cada entrenador
ALTER TABLE entrenador ADD COLUMN sprite VARCHAR(50);

UPDATE entrenador e
SET sprite = v.sprite
FROM (VALUES
    ('Ash', 'ash'), ('Misty', 'misty'), ('Brock', 'brock'), ('Gary', 'blue'), ('Cynthia', 'cynthia'), ('Iris', 'iris')
) AS v(nombre, sprite)
WHERE e.nombre = v.nombre;

INSERT INTO pokemon (nombre, nivel, hp, fecha_captura, numero_pokedex, entrenador_id)
SELECT v.nombre, v.nivel, v.hp, v.fecha_captura, v.numero_pokedex, e.id
FROM (VALUES
    -- Pokemon nuevos
    ('Snorlax', 44, 160, DATE '2026-09-15', 143, 'Ash'),
    ('Torterra', 41, 95, DATE '2026-09-17', 389, 'Ash'),
    ('Dragonite', 56, 91, DATE '2026-09-19', 149, 'Ash'),
    ('Gengar', 39, 60, DATE '2026-09-21', 94, 'Ash'),
    ('Staryu', 19, 30, DATE '2026-09-23', 120, 'Misty'),
    ('Vaporeon', 35, 130, DATE '2026-09-25', 134, 'Misty'),
    ('Politoed', 33, 90, DATE '2026-09-27', 186, 'Misty'),
    ('Azumarill', 31, 100, DATE '2026-09-29', 184, 'Misty'),
    ('Geodude', 22, 40, DATE '2026-10-01', 74, 'Brock'),
    ('Steelix', 42, 75, DATE '2026-10-03', 208, 'Brock'),
    ('Vulpix', 20, 38, DATE '2026-10-05', 37, 'Brock'),
    ('Swampert', 40, 100, DATE '2026-10-07', 260, 'Brock'),
    ('Blissey', 36, 255, DATE '2026-10-09', 242, 'Brock'),
    ('Magmortar', 46, 75, DATE '2026-10-11', 467, 'Gary'),
    ('Alakazam', 47, 55, DATE '2026-10-13', 65, 'Gary'),
    ('Pinsir', 34, 65, DATE '2026-10-15', 127, 'Gary'),
    ('Gastrodon', 58, 111, DATE '2026-10-17', 423, 'Cynthia'),
    ('Glaceon', 57, 65, DATE '2026-10-19', 471, 'Cynthia'),
    ('Braviary', 59, 100, DATE '2026-10-21', 628, 'Cynthia'),
    ('Hydreigon', 64, 92, DATE '2026-10-23', 635, 'Iris'),
    ('Archeops', 43, 75, DATE '2026-10-25', 567, 'Iris'),
    ('Druddigon', 45, 77, DATE '2026-10-27', 621, 'Iris'),
    ('Axew', 12, 46, DATE '2026-10-29', 610, 'Iris'),
    -- Repetidos: el mismo Pokemon con otro entrenador y otro nivel
    ('Lapras', 29, 130, DATE '2026-10-31', 131, 'Ash'),
    ('Arcanine', 37, 90, DATE '2026-11-02', 59, 'Ash'),
    ('Togekiss', 38, 85, DATE '2026-11-04', 468, 'Ash'),
    ('Pikachu', 21, 35, DATE '2026-11-06', 25, 'Misty'),
    ('Blastoise', 39, 79, DATE '2026-11-08', 9, 'Misty'),
    ('Milotic', 44, 95, DATE '2026-11-10', 350, 'Misty'),
    ('Bulbasaur', 11, 45, DATE '2026-11-12', 1, 'Brock'),
    ('Lucario', 33, 70, DATE '2026-11-14', 448, 'Brock'),
    ('Garchomp', 50, 108, DATE '2026-11-16', 445, 'Brock'),
    ('Pikachu', 27, 35, DATE '2026-11-18', 25, 'Gary'),
    ('Charizard', 48, 78, DATE '2026-11-20', 6, 'Gary'),
    ('Gyarados', 38, 95, DATE '2026-11-22', 130, 'Gary'),
    ('Lucario', 63, 70, DATE '2026-11-24', 448, 'Cynthia'),
    ('Umbreon', 56, 95, DATE '2026-11-26', 197, 'Cynthia'),
    ('Gengar', 62, 60, DATE '2026-11-28', 94, 'Cynthia'),
    ('Dragonite', 57, 91, DATE '2026-11-30', 149, 'Iris'),
    ('Garchomp', 54, 108, DATE '2026-12-02', 445, 'Iris'),
    ('Pikachu', 15, 35, DATE '2026-12-04', 25, 'Iris')
) AS v(nombre, nivel, hp, fecha_captura, numero_pokedex, entrenador)
JOIN entrenador e ON e.nombre = v.entrenador;

-- Tipos de los Pokemon que se acaban de agregar
INSERT INTO pokemon_tipo (pokemon_id, tipo_id)
SELECT p.id, t.id
FROM (VALUES
    ('Snorlax', 'Normal'),
    ('Torterra', 'Planta'), ('Torterra', 'Tierra'),
    ('Dragonite', 'Dragón'), ('Dragonite', 'Volador'),
    ('Gengar', 'Fantasma'), ('Gengar', 'Veneno'),
    ('Staryu', 'Agua'),
    ('Vaporeon', 'Agua'),
    ('Politoed', 'Agua'),
    ('Azumarill', 'Agua'), ('Azumarill', 'Hada'),
    ('Geodude', 'Roca'), ('Geodude', 'Tierra'),
    ('Steelix', 'Acero'), ('Steelix', 'Tierra'),
    ('Vulpix', 'Fuego'),
    ('Swampert', 'Agua'), ('Swampert', 'Tierra'),
    ('Blissey', 'Normal'),
    ('Magmortar', 'Fuego'),
    ('Alakazam', 'Psíquico'),
    ('Pinsir', 'Bicho'),
    ('Gastrodon', 'Agua'), ('Gastrodon', 'Tierra'),
    ('Glaceon', 'Hielo'),
    ('Braviary', 'Normal'), ('Braviary', 'Volador'),
    ('Hydreigon', 'Siniestro'), ('Hydreigon', 'Dragón'),
    ('Archeops', 'Roca'), ('Archeops', 'Volador'),
    ('Druddigon', 'Dragón'),
    ('Axew', 'Dragón'),
    ('Lapras', 'Agua'), ('Lapras', 'Hielo'),
    ('Arcanine', 'Fuego'),
    ('Togekiss', 'Hada'), ('Togekiss', 'Volador'),
    ('Pikachu', 'Eléctrico'),
    ('Blastoise', 'Agua'),
    ('Milotic', 'Agua'),
    ('Bulbasaur', 'Planta'), ('Bulbasaur', 'Veneno'),
    ('Lucario', 'Lucha'), ('Lucario', 'Acero'),
    ('Garchomp', 'Dragón'), ('Garchomp', 'Tierra'),
    ('Charizard', 'Fuego'), ('Charizard', 'Volador'),
    ('Gyarados', 'Agua'), ('Gyarados', 'Volador'),
    ('Umbreon', 'Siniestro')
) AS v(pokemon, tipo)
JOIN pokemon p ON p.nombre = v.pokemon
JOIN tipo t ON t.nombre = v.tipo
WHERE NOT EXISTS (SELECT 1 FROM pokemon_tipo pt WHERE pt.pokemon_id = p.id);
