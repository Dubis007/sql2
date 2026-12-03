# Base de Datos: Universidad

Diseño e implementación en SQL de una base de datos relacional normalizada hasta la **Forma Normal de Boyce-Codd (FNBC)**. El proyecto parte de una tabla monolítica inicial (`Universidad`) con problemas de redundancia, dependencias parciales y dependencias transitivas, transformándola en un esquema limpio de 5 tablas relacionadas.

---

## Proceso de Normalización

- **Primera Forma Normal (1FN):** Se garantizó la atomicidad de los datos dividiendo los nombres completos de estudiantes y profesores en `nom1`, `nom2`, `ape1` y `ape2` (configurando el segundo nombre y segundo apellido como opcionales mediante `NULL`).
- **Segunda Forma Normal (2FN):** Se eliminaron las dependencias parciales creando la tabla puente `est_cursos` con llave primaria compuesta `(id_curso, id_est)` para resolver la relación de muchos a muchos (`N:M`) entre alumnos y materias. El atributo `horario` se ubicó en `cursos` al depender únicamente de la materia y no del estudiante.
- **Tercera Forma Normal (3FN):** Se eliminaron las dependencias transitivas separando los departamentos en su propia tabla (`depto`), asegurando que cada atributo no clave dependa únicamente de la llave primaria de su tabla.
- **Forma Normal de Boyce-Codd (FNBC):** Se verificó que en todas las tablas todo determinante corresponda exclusivamente a una llave candidata (llave primaria simple en las 4 entidades principales y llave primaria compuesta en `est_cursos`).

---

## Estructura de la Base de Datos

1. **`depto`**: Catálogo de departamentos académicos (`id` PK, `nombre`).
2. **`estudiante`**: Información personal de los alumnos (`id` PK, `nom1`, `nom2`, `ape1`, `ape2`).
3. **`profesor`**: Información de los docentes y su adscripción (`id` PK, `nom1`, `nom2`, `ape1`, `ape2`, `id_depto` FK).
4. **`cursos`**: Materias ofertadas, horario, docente asignado y departamento que las ofrece (`id` PK, `nombre`, `horario`, `id_prof` FK, `id_depto` FK).
5. **`est_cursos`**: Tabla intermedia de inscripciones (`id_curso` PK/FK, `id_est` PK/FK).

---

## Decisión de Diseño: ¿Por qué `profesor` y `cursos` tienen `id_depto`?

La presencia de la llave foránea `id_depto` en ambas tablas **no genera redundancia ni rompe la 3FN**, ya que responde a una regla de negocio específica y representa dos relaciones distintas:

- **`profesor.id_depto` (Adscripción):** Indica a qué departamento académico pertenece o está contratado el docente (por ejemplo, _Departamento de Matemáticas_).
- **`cursos.id_depto` (Oferta académica):** Indica qué departamento o facultad ofrece la asignatura dentro de su plan de estudios (por ejemplo, _Departamento de Ingeniería_).

De esta manera, el modelo permite que un profesor adscrito a un departamento (como Matemáticas) pueda impartir materias transversales (como Cálculo) ofertadas por otro departamento (como Ingeniería) sin comprometer la integridad de los datos.
