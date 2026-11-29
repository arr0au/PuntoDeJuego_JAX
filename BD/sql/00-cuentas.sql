CREATE USER IF NOT EXISTS 'puntdejoc_admin' @'localhost' IDENTIFIED BY '<CONTRASEÑA_ADMIN>';

GRANT ALL PRIVILEGES ON puntdejoc.* TO 'puntdejoc_admin' @'localhost';

CREATE USER IF NOT EXISTS 'portal_lectura' @'127.0.0.1' IDENTIFIED BY '<CONTRASEÑA_PORTAL>';

GRANT SELECT ON puntdejoc.* TO 'portal_lectura' @'127.0.0.1';

SHOW GRANTS FOR 'puntdejoc_admin' @'localhost';

SHOW GRANTS FOR 'portal_lectura' @'127.0.0.1';