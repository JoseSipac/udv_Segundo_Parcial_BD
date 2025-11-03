
// 1) Compañeros de grupo de "Juan Pérez"
MATCH (juan:Estudiante {nombre:"Juan Pérez"})-[:PERTENECE_A]->(g:GrupoDeEstudio)
MATCH (comp:Estudiante)-[:PERTENECE_A]->(g)
WHERE comp <> juan
RETURN DISTINCT comp.nombre AS companero;

// 2) Nº de estudiantes que recomiendan al profesor "Carlos García"
MATCH (e:Estudiante)-[:RECOMIENDA]->(p:Profesor {nombre:"Carlos García"})
RETURN count(DISTINCT e) AS total_recomendaciones;

// 3) Grupos asociados al curso "Bases de Datos II"
MATCH (g:GrupoDeEstudio)-[:ASOCIADO_A]->(c:Curso {nombre:"Bases de Datos II"})
RETURN DISTINCT g.nombre AS grupo;
