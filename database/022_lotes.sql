-- ============================================================
-- 022_lotes.sql — Módulo de gestión de lotes del parque
-- ============================================================

CREATE TABLE `lotes` (
    `id`                int(11)       NOT NULL AUTO_INCREMENT,
    `numero_lote`       varchar(50)   NOT NULL,
    `sector`            varchar(100)  DEFAULT NULL,
    `superficie_m2`     decimal(10,2) DEFAULT NULL,
    `estado`            enum('disponible','ocupado','reservado') NOT NULL DEFAULT 'disponible',
    `geometria_terreno` longtext      DEFAULT NULL COMMENT 'GeoJSON Polygon serializado',
    `empresa_id`        int(11)       DEFAULT NULL,
    `created_at`        timestamp     NOT NULL DEFAULT current_timestamp(),
    `updated_at`        timestamp     NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_numero_lote` (`numero_lote`),
    KEY `idx_estado`  (`estado`),
    KEY `idx_empresa` (`empresa_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

ALTER TABLE `lotes`
    ADD CONSTRAINT `lotes_ibfk_1`
        FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`) ON DELETE SET NULL;
