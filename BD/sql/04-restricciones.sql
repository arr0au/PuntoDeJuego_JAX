USE puntdejoc;

INSERT INTO
    activitats (
        id,
        joc_id,
        titol,
        tipus,
        estat,
        data,
        lloc,
        places
    )
VALUES (
        99,
        999,
        'Prueba FK',
        'trobada',
        'oberta',
        '2026-12-01',
        'Local',
        10
    );

INSERT INTO
    activitats (
        id,
        joc_id,
        titol,
        tipus,
        estat,
        data,
        lloc,
        places
    )
VALUES (
        99,
        1,
        'Prueba plazas',
        'trobada',
        'oberta',
        '2026-12-01',
        'Local',
        0
    );

INSERT INTO
    inscripcions (id, activitat_id, alias)
VALUES (99, 2, 'Aina');

INSERT INTO
    partides (
        id,
        ronda_id,
        participant_a,
        participant_b,
        resultat
    )
VALUES (99, 3, 1, 1, NULL);

SELECT (
        SELECT COUNT(*)
        FROM activitats
        WHERE
            id = 99
    ) AS activitats_99,
    (
        SELECT COUNT(*)
        FROM inscripcions
        WHERE
            id = 99
    ) AS inscripcions_99,
    (
        SELECT COUNT(*)
        FROM partides
        WHERE
            id = 99
    ) AS partides_99;