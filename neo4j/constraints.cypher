
// Constraints de unicidad (Neo4j 4.4+/5.x)
CREATE CONSTRAINT estudiante_nombre IF NOT EXISTS
FOR (e:Estudiante) REQUIRE e.nombre IS UNIQUE;

CREATE CONSTRAINT grupo_nombre IF NOT EXISTS
FOR (g:GrupoDeEstudio) REQUIRE g.nombre IS UNIQUE;

CREATE CONSTRAINT curso_codigo IF NOT EXISTS
FOR (c:Curso) REQUIRE c.codigo IS UNIQUE;

CREATE CONSTRAINT profesor_nombre IF NOT EXISTS
FOR (p:Profesor) REQUIRE p.nombre IS UNIQUE;

// Verificación
SHOW CONSTRAINTS;
