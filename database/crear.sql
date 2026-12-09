-- MySQL 8. Esquema propuesto; configurar DB_URL con este nombre.
CREATE DATABASE IF NOT EXISTS gestion_hotelera CHARACTER SET utf8mb4;
USE gestion_hotelera;
CREATE TABLE IF NOT EXISTS usuario (
 id BIGINT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(255) NOT NULL,
 email VARCHAR(255) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL
);
CREATE TABLE IF NOT EXISTS huesped (
 id BIGINT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(255) NOT NULL,
 documento VARCHAR(255) NOT NULL,
 email VARCHAR(255) NOT NULL
);
CREATE TABLE IF NOT EXISTS habitacion (
 id BIGINT AUTO_INCREMENT PRIMARY KEY,
 numero VARCHAR(255) NOT NULL,
 tipo VARCHAR(255) NOT NULL,
 precio DECIMAL(19,2) NOT NULL
);
CREATE TABLE IF NOT EXISTS reserva (
 id BIGINT AUTO_INCREMENT PRIMARY KEY,
 huesped_id BIGINT NOT NULL,
 habitacion_id BIGINT NOT NULL,
 fecha_entrada DATE NOT NULL,
 fecha_salida DATE NOT NULL
);
-- Consultas para la sustentacion, despues de registrar datos desde la API.
SHOW TABLES;
SELECT id,nombre,email FROM usuario;
SELECT * FROM huesped;
SELECT * FROM habitacion;
SELECT * FROM reserva;

