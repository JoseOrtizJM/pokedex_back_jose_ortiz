# Pokédex: backend

API REST para registrar, consultar y administrar Pokémon y sus entrenadores. Toda la información se guarda en PostgreSQL.

La aplicación web está en otro repositorio: [pokedex_front_jose_ortiz](https://github.com/JoseOrtizJM/pokedex_front_jose_ortiz).

## Tecnologías

- Java 17
- Spring Boot 3.5
- PostgreSQL 18
- Flyway (migraciones de la base de datos)
- Maven (incluido en el proyecto, no hay que instalarlo)

## Cómo ejecutarlo

Necesitas tener instalados Java 17, PostgreSQL 18 y Git.

### 1. Clonar el repositorio

```bash
git clone https://github.com/JoseOrtizJM/pokedex_back_jose_ortiz.git
cd pokedex_back_jose_ortiz
```

### 2. Crear la base de datos

En pgAdmin o en psql, crea una base vacía llamada `pokedex`:

```sql
CREATE DATABASE pokedex;
```

No hay que ejecutar ningún otro script: al iniciar, Flyway crea las tablas y carga los datos.

### 3. Indicar la contraseña de PostgreSQL

La contraseña no está en el código. Se lee de la variable de entorno `DB_PASSWORD`, que debe definirse en la misma terminal donde se inicia el proyecto.

Windows (PowerShell):

```powershell
$env:DB_PASSWORD = "contraseña_de_postgresql"
```

Linux o macOS:

```bash
export DB_PASSWORD="tu_contraseña"
```

La conexión usa el usuario `postgres` en `localhost:5432`. Si tu instalación es distinta, cámbialo en `src/main/resources/application.properties`.

### 4. Iniciar

Windows (PowerShell):

```powershell
.\mvnw spring-boot:run
```

Linux o macOS:

```bash
sh mvnw spring-boot:run
```

La API queda en `http://localhost:8080/api`. Para comprobarla, abre <http://localhost:8080/api/pokemon> en el navegador: debe mostrar la lista de Pokémon.

## Endpoints

| Método | Ruta | Qué hace | Respuesta |
|---|---|---|---|
| GET | `/api/pokemon` | Lista los Pokémon con su entrenador y tipos | 200 |
| POST | `/api/pokemon` | Registra un Pokémon | 201 |
| PATCH | `/api/pokemon/{id}/nivel` | Cambia el nivel | 200 |
| DELETE | `/api/pokemon/{id}` | Elimina un Pokémon | 204 |
| GET | `/api/entrenadores` | Lista los entrenadores | 200 |
| GET | `/api/tipos` | Lista los tipos y sus debilidades | 200 |

## Base de datos

```mermaid
erDiagram
    entrenador ||--o{ pokemon : tiene
    pokemon ||--|{ pokemon_tipo : ""
    tipo ||--o{ pokemon_tipo : ""
    tipo ||--o{ tipo_debilidad : ""
    entrenador {
        bigint id PK
        varchar nombre
        varchar sprite
    }
    pokemon {
        bigint id PK
        varchar nombre
        int nivel
        int hp
        date fecha_captura
        int numero_pokedex
        bigint entrenador_id FK
    }
    tipo {
        bigint id PK
        varchar nombre
    }
    pokemon_tipo {
        bigint pokemon_id FK
        bigint tipo_id FK
    }
    tipo_debilidad {
        bigint tipo_id FK
        bigint debil_ante_id FK
    }
```

Las migraciones están en `src/main/resources/db/migration` y se ejecutan en orden:

| Archivo | Contenido |
|---|---|
| `V1__tablas.sql` | Tablas |
| `V2__datos.sql` | Tipos, debilidades, entrenadores y primeros Pokémon |
| `V3__numero_pokedex.sql` | Número de Pokédex |
| `V4__mas_pokemon.sql` | Más Pokémon y la imagen de cada entrenador |

En total cargan 6 entrenadores, 68 Pokémon y los 18 tipos.

## Colección de Postman

1. En Postman, elige **Import** y selecciona `postman/pokedex.postman_collection.json`.
2. Con la API iniciada, ejecuta la colección completa con **Run**.

Incluye las seis operaciones y tres casos de error, y cada petición comprueba el código de respuesta. Conviene ejecutarla en orden, porque el Pokémon que se registra es el que después se edita y se elimina.

## Organización del código

El proyecto sigue el patrón MVC. La vista es la aplicación de Angular, que recibe los datos en JSON.

| Carpeta | Contenido |
|---|---|
| `controlador` | Recibe las peticiones HTTP |
| `servicio` | Reglas de la aplicación |
| `repositorio` | Consultas a la base de datos |
| `modelo` | Entidades que representan las tablas |
| `dto` | Datos que entran y salen de la API, con sus validaciones |
| `excepcion` | Errores y sus mensajes |
| `configuracion` | Permiso para que el frontend use la API (CORS) |


## Problemas frecuentes

| Problema | Solución |
|---|---|
| El error dice `Could not resolve placeholder 'DB_PASSWORD'` | Define la variable en la misma terminal (paso 3) |
| Falla la autenticación del usuario `postgres` | Revisa que `DB_PASSWORD` tenga la contraseña correcta |
| No existe la base de datos `pokedex` | Créala (paso 2) |
| El puerto 8080 está ocupado | Cierra el otro programa que lo usa |