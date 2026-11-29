USE puntdejoc;

SELECT a.id, a.titol, j.nom AS joc, a.tipus, a.data, a.lloc, a.places
FROM activitats a
    JOIN jocs j ON j.id = a.joc_id
WHERE
    a.estat = 'oberta'
ORDER BY a.data, a.id;

SELECT i.id, i.alias
FROM inscripcions i
WHERE
    i.activitat_id = 2
ORDER BY i.alias;

SELECT
    p.id AS partida,
    r.numero AS ronda,
    ia.alias AS jugador_a,
    ib.alias AS jugador_b
FROM
    partides p
    JOIN rondes r ON r.id = p.ronda_id
    JOIN inscripcions ia ON ia.id = p.participant_a
    JOIN inscripcions ib ON ib.id = p.participant_b
WHERE
    r.activitat_id = 2
    AND p.resultat IS NULL
ORDER BY r.numero, p.id;

UPDATE partides SET resultat = 'B' WHERE id = 3;

SELECT
    id,
    ronda_id,
    participant_a,
    participant_b,
    resultat
FROM partides
WHERE
    id = 3;