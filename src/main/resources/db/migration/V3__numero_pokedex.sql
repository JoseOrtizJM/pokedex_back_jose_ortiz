ALTER TABLE pokemon
    ADD COLUMN numero_pokedex INTEGER CHECK (numero_pokedex BETWEEN 1 AND 1025);

UPDATE pokemon p
SET numero_pokedex = v.numero
FROM (VALUES
('Pikachu', 25), ('Charizard', 6), ('Bulbasaur', 1), ('Lucario', 448),
('Greninja', 658), ('Starmie', 121), ('Gyarados', 130), ('Lapras', 131),
('Psyduck', 54), ('Onix', 95), ('Crobat', 169), ('Sudowoodo', 185),
('Chansey', 113), ('Blastoise', 9), ('Arcanine', 59), ('Umbreon', 197),
('Scizor', 212), ('Nidoking', 34), ('Electivire', 466), ('Garchomp', 445),
('Spiritomb', 442), ('Roserade', 407), ('Milotic', 350), ('Togekiss', 468),
('Haxorus', 612), ('Excadrill', 530), ('Emolga', 587)
) AS v(nombre, numero)
WHERE p.nombre = v.nombre;
