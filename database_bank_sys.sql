-- Schema vuoto del database "hsbank" usato dal progetto JavaProject (Bank_sys).
-- Uso: mysql -u root -p < database_bank_sys.sql
-- Non cancella nulla: crea solo ciò che manca. Per i dati di esempio usa db_java_project.sql.

CREATE DATABASE IF NOT EXISTS hsbank CHARACTER SET utf8mb4;
USE hsbank;

CREATE TABLE IF NOT EXISTS customer (
  id        INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  cust_id   VARCHAR(20)  NOT NULL UNIQUE,
  firstname VARCHAR(255) NOT NULL,
  lastname  VARCHAR(255) NOT NULL,
  street    VARCHAR(255),
  city      VARCHAR(255),
  phone     VARCHAR(20)          -- testo: un cellulare non entra in un INT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS account (
  id       INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  acc_id   VARCHAR(20) NOT NULL UNIQUE,
  cust_id  VARCHAR(20) NOT NULL,
  acc_type VARCHAR(50) NOT NULL,
  balance  INT NOT NULL DEFAULT 0,
  CONSTRAINT chk_account_balance CHECK (balance >= 0),
  CONSTRAINT fk_account_customer FOREIGN KEY (cust_id) REFERENCES customer (cust_id)
) ENGINE=InnoDB;

-- In deposit e withdraw "balance" è il saldo prima dell'operazione, "date" è AAAA/MM/GG
CREATE TABLE IF NOT EXISTS deposit (
  id      INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  acc_id  VARCHAR(20) NOT NULL,
  cust_id VARCHAR(20) NOT NULL,
  date    VARCHAR(20) NOT NULL,
  balance INT NOT NULL,
  deposit INT NOT NULL,
  CONSTRAINT fk_deposit_account FOREIGN KEY (acc_id) REFERENCES account (acc_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS withdraw (
  id       INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  acc_id   VARCHAR(20) NOT NULL,
  cust_id  VARCHAR(20) NOT NULL,
  date     VARCHAR(20) NOT NULL,
  balance  INT NOT NULL,
  withdraw INT NOT NULL,
  CONSTRAINT fk_withdraw_account FOREIGN KEY (acc_id) REFERENCES account (acc_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS transfer (
  id         INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  f_account  VARCHAR(20) NOT NULL,
  to_account VARCHAR(20) NOT NULL,
  amount     INT NOT NULL,
  CONSTRAINT fk_transfer_from FOREIGN KEY (f_account) REFERENCES account (acc_id),
  CONSTRAINT fk_transfer_to   FOREIGN KEY (to_account) REFERENCES account (acc_id)
) ENGINE=InnoDB;
