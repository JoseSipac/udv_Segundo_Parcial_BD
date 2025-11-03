
// MATCH (n) DETACH DELETE n;

// Nodos base
MERGE (jp:Estudiante {nombre:"Juan Pérez", carnet:"2025001", carrera:"Sistemas"})
MERGE (ma:Estudiante {nombre:"María López", carnet:"2025002", carrera:"Industrial"})
MERGE (lc:Estudiante {nombre:"Luis Castillo", carnet:"2025003", carrera:"Sistemas"})
MERGE (an:Estudiante {nombre:"Ana Torres", carnet:"2025004", carrera:"Civil"})

MERGE (cg:Profesor {nombre:"Carlos García", depto:"Computación"})

MERGE (bd2:Curso {codigo:"BD2-2025", nombre:"Bases de Datos II", semestre:"2025-2"})
MERGE (ia1:Curso {codigo:"IA1-2025", nombre:"Introducción a IA", semestre:"2025-2"})

MERGE (g1:GrupoDeEstudio {nombre:"BD2 – Estudio Nocturno", tema:"BD"})
MERGE (g2:GrupoDeEstudio {nombre:"Algoritmos Avanzados", tema:"Algoritmos"})
MERGE (g3:GrupoDeEstudio {nombre:"IA Principiantes", tema:"IA"})

// Relaciones grupos-cursos
MERGE (g1)-[:ASOCIADO_A]->(bd2)
MERGE (g2)-[:ASOCIADO_A]->(bd2)
MERGE (g3)-[:ASOCIADO_A]->(ia1)

// Pertenencia estudiantes
MERGE (jp)-[:PERTENECE_A {rol:"miembro"}]->(g1)
MERGE (ma)-[:PERTENECE_A {rol:"miembro"}]->(g1)
MERGE (lc)-[:PERTENECE_A {rol:"miembro"}]->(g2)
MERGE (an)-[:PERTENECE_A {rol:"miembro"}]->(g3)

// Seguimientos
MERGE (jp)-[:SIGUE {desde:date()}]->(ma)
MERGE (ma)-[:SIGUE {desde:date()}]->(lc)
MERGE (jp)-[:SIGUE {desde:date()}]->(lc)

// Recomendaciones a profesor
MERGE (jp)-[:RECOMIENDA {razon:"Explica claro", fecha:date()}]->(cg)
MERGE (ma)-[:RECOMIENDA {razon:"Material actualizado", fecha:date()}]->(cg)

// (Opcional) Visualización rápida
// MATCH (n)-[r]->(m) RETURN n,r,m LIMIT 100;
