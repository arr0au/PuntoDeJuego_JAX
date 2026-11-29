<?php
require __DIR__ . '/../../BD/src/funciones.php';

$tipus = ['trobada' => 'Encuentro', 'torneig' => 'Torneo'];
$estats = ['borrador' => 'Borrador', 'oberta' => 'Inscripción abierta', 'en_curs' => 'En curso', 'finalitzada' => 'Finalizada'];

try {
    $activitats = db()->query(
        "SELECT a.id, a.titol, a.tipus, a.estat, a.data, a.lloc, a.places, j.nom AS joc
            FROM activitats a
            JOIN jocs j ON j.id = a.joc_id
            WHERE a.estat <> 'borrador'
            ORDER BY a.data, a.id"
    )->fetchAll();
} catch (PDOException $e) {
    error_log($e->getMessage());
    http_response_code(503);
    exit('No se puede consultar la base de datos. Comprueba el servicio, las credenciales y el registro del servidor.');
}
?>
<!doctype html>
<html lang="es">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <title>Punto de Juego</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>
    <h1>Actividades de Punto de Juego</h1>
    <?php if (!$activitats): ?>
        <p>No hay actividades publicadas.</p>
    <?php endif; ?>
    <?php foreach ($activitats as $activitat): ?>
        <article>
            <h2><?= h($activitat['titol']) ?></h2>
            <p>
                <?= h($tipus[$activitat['tipus']] ?? $activitat['tipus']) ?> de <?= h($activitat['joc']) ?>
                <?= h($estats[$activitat['estat']] ?? $activitat['estat']) ?>
            </p>
            <p>
                <?= h($estats[$activitat['estat']] ?? $activitat['estat']) ?> ·
                <?= h(date('d/m/Y', strtotime($activitat['data']))) ?>
            </p>
            <p>
                <?= h($activitat['lloc']) ?>
                <?= h((string) $activitat['places']) ?> plazas
            </p>
        </article>
    <?php endforeach; ?>
    <p>Respuesta generada en el servidor: <?= date('H:i:s') ?></p>
</body>

</html>