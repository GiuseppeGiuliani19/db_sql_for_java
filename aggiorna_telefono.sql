-- Da eseguire una volta su un database hsbank già esistente, creato con db_java_project.sql.
-- La colonna phone era INT e rifiutava i cellulari (massimo 2147483647). I dati restano.
ALTER TABLE hsbank.customer MODIFY phone VARCHAR(20);
