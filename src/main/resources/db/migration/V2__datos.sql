INSERT INTO entrenador (nombre) VALUES
('Ash'), ('Misty'), ('Brock'), ('Gary'), ('Cynthia'), ('Iris');

INSERT INTO tipo (nombre) VALUES
('Normal'), ('Fuego'), ('Agua'), ('Eléctrico'), ('Planta'), ('Hielo'),
('Lucha'), ('Veneno'), ('Tierra'), ('Volador'), ('Psíquico'), ('Bicho'),
('Roca'), ('Fantasma'), ('Dragón'), ('Siniestro'), ('Acero'), ('Hada');

INSERT INTO pokemon (nombre, nivel, hp, fecha_captura, entrenador_id) VALUES
('Pikachu', 35, 35, '2026-01-10', 1),
('Charizard', 42, 78, '2026-01-19', 1),
('Bulbasaur', 14, 45, '2026-01-28', 1),
('Lucario', 38, 70, '2026-02-06', 1),
('Greninja', 40, 72, '2026-02-15', 1),
('Starmie', 34, 60, '2026-02-24', 2),
('Gyarados', 36, 95, '2026-03-05', 2),
('Lapras', 32, 130, '2026-03-14', 2),
('Psyduck', 18, 50, '2026-03-23', 2),
('Onix', 28, 35, '2026-04-01', 3),
('Crobat', 37, 85, '2026-04-10', 3),
('Sudowoodo', 25, 70, '2026-04-19', 3),
('Chansey', 30, 250, '2026-04-28', 3),
('Blastoise', 45, 79, '2026-05-07', 4),
('Arcanine', 41, 90, '2026-05-16', 4),
('Umbreon', 39, 95, '2026-05-25', 4),
('Scizor', 40, 70, '2026-06-03', 4),
('Nidoking', 43, 81, '2026-06-12', 4),
('Electivire', 44, 75, '2026-06-21', 4),
('Garchomp', 66, 108, '2026-06-30', 5),
('Spiritomb', 61, 50, '2026-07-09', 5),
('Roserade', 60, 60, '2026-07-18', 5),
('Milotic', 63, 95, '2026-07-27', 5),
('Togekiss', 60, 85, '2026-08-05', 5),
('Haxorus', 55, 76, '2026-08-14', 6),
('Excadrill', 47, 110, '2026-08-23', 6),
('Emolga', 29, 55, '2026-09-01', 6);

INSERT INTO pokemon_tipo (pokemon_id, tipo_id)
SELECT p.id, t.id
FROM (VALUES
('Pikachu', 'Eléctrico'),
('Charizard', 'Fuego'), ('Charizard', 'Volador'),
('Bulbasaur', 'Planta'), ('Bulbasaur', 'Veneno'),
('Lucario', 'Lucha'), ('Lucario', 'Acero'),
('Greninja', 'Agua'), ('Greninja', 'Siniestro'),
('Starmie', 'Agua'), ('Starmie', 'Psíquico'),
('Gyarados', 'Agua'), ('Gyarados', 'Volador'),
('Lapras', 'Agua'), ('Lapras', 'Hielo'),
('Psyduck', 'Agua'),
('Onix', 'Roca'), ('Onix', 'Tierra'),
('Crobat', 'Veneno'), ('Crobat', 'Volador'),
('Sudowoodo', 'Roca'),
('Chansey', 'Normal'),
('Blastoise', 'Agua'),
('Arcanine', 'Fuego'),
('Umbreon', 'Siniestro'),
('Scizor', 'Bicho'), ('Scizor', 'Acero'),
('Nidoking', 'Veneno'), ('Nidoking', 'Tierra'),
('Electivire', 'Eléctrico'),
('Garchomp', 'Dragón'), ('Garchomp', 'Tierra'),
('Spiritomb', 'Fantasma'), ('Spiritomb', 'Siniestro'),
('Roserade', 'Planta'), ('Roserade', 'Veneno'),
('Milotic', 'Agua'),
('Togekiss', 'Hada'), ('Togekiss', 'Volador'),
('Haxorus', 'Dragón'),
('Excadrill', 'Tierra'), ('Excadrill', 'Acero'),
('Emolga', 'Eléctrico'), ('Emolga', 'Volador')
) AS v(pokemon, tipo)
JOIN pokemon p ON p.nombre = v.pokemon
JOIN tipo t ON t.nombre = v.tipo;

INSERT INTO tipo_debilidad (tipo_id, debil_ante_id)
SELECT t.id, d.id
FROM (VALUES
('Normal', 'Lucha'),
('Fuego', 'Tierra'), ('Fuego', 'Roca'), ('Fuego', 'Agua'),
('Agua', 'Planta'), ('Agua', 'Eléctrico'),
('Eléctrico', 'Tierra'),
('Planta', 'Volador'), ('Planta', 'Veneno'), ('Planta', 'Bicho'), ('Planta', 'Fuego'), ('Planta', 'Hielo'),
('Hielo', 'Lucha'), ('Hielo', 'Roca'), ('Hielo', 'Acero'), ('Hielo', 'Fuego'),
('Lucha', 'Volador'), ('Lucha', 'Psíquico'), ('Lucha', 'Hada'),
('Veneno', 'Tierra'), ('Veneno', 'Psíquico'),
('Tierra', 'Agua'), ('Tierra', 'Planta'), ('Tierra', 'Hielo'),
('Volador', 'Roca'), ('Volador', 'Eléctrico'), ('Volador', 'Hielo'),
('Psíquico', 'Bicho'), ('Psíquico', 'Fantasma'), ('Psíquico', 'Siniestro'),
('Bicho', 'Volador'), ('Bicho', 'Roca'), ('Bicho', 'Fuego'),
('Roca', 'Lucha'), ('Roca', 'Tierra'), ('Roca', 'Acero'), ('Roca', 'Agua'), ('Roca', 'Planta'),
('Fantasma', 'Fantasma'), ('Fantasma', 'Siniestro'),
('Dragón', 'Hielo'), ('Dragón', 'Dragón'), ('Dragón', 'Hada'),
('Siniestro', 'Lucha'), ('Siniestro', 'Bicho'), ('Siniestro', 'Hada'),
('Acero', 'Lucha'), ('Acero', 'Tierra'), ('Acero', 'Fuego'),
('Hada', 'Veneno'), ('Hada', 'Acero')
) AS v(tipo, debil_ante)
JOIN tipo t ON t.nombre = v.tipo
JOIN tipo d ON d.nombre = v.debil_ante;