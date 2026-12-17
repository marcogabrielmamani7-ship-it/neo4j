// BASE DE DATOS II - UMSA
// Bases de datos orientadas a grafos: Neo4j y Cypher
// Ejecutar cada bloque por separado, en una base de practica vacia.

// 1. Crear los nodos (ejecutar una sola vez)
CREATE (c:Persona {nombre:'carlos'}),
       (a:Persona {nombre:'ana'}),
       (l:Persona {nombre:'luis'}),
       (m:Persona {nombre:'maria'})
RETURN c,a,l,m;

// 2. Crear las relaciones (ejecutar una sola vez)
MATCH (c:Persona {nombre:'carlos'}),
      (a:Persona {nombre:'ana'}),
      (l:Persona {nombre:'luis'}),
      (m:Persona {nombre:'maria'})
CREATE (c)-[:AMIGO_DE {desde:2020}]->(a),
       (a)-[:AMIGO_DE]->(l),
       (a)-[:AMIGO_DE]->(m);

// 3. Visualizar el grafo conectado
MATCH p = ()-->()
RETURN p;

// 4. Consultar amistades directas
// Resultado esperado: ana
MATCH (c:Persona {nombre:'carlos'})-[:AMIGO_DE]->(a)
RETURN a.nombre;

// 5. Consultar amigos de amigos
// Resultado esperado: luis, maria
MATCH (c:Persona {nombre:'carlos'})-[:AMIGO_DE]->(a)
      -[:AMIGO_DE]->(b)
RETURN DISTINCT b.nombre;

// 6. Recorrido de longitud variable (de uno a tres saltos salientes)
// Resultado esperado: ana, luis, maria (sin orden garantizado)
MATCH (c:Persona {nombre:'carlos'})-[:AMIGO_DE*1..3]->(p)
RETURN DISTINCT p.nombre;

// Limpieza opcional: elimina TODOS los datos de la base conectada.
// Usar exclusivamente en una base de practica desechable.
// MATCH (n) DETACH DELETE n;

// Verificar cantidad de nodos despues de la limpieza:
// MATCH (n) RETURN count(n) AS total;
