-- =============================================================================
-- ED Custom Core — Esquema base mínimo
-- =============================================================================
-- Compatible con cualquier nombre de base de datos asignado por txAdmin.
-- Amplía esta tabla o añade tus propias tablas según evolucione tu framework.
-- =============================================================================

CREATE TABLE IF NOT EXISTS `ed_players` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `license` VARCHAR(64) NOT NULL,
    `name` VARCHAR(64) NOT NULL,
    `cash` INT NOT NULL DEFAULT 500,
    `bank` INT NOT NULL DEFAULT 2500,
    `job` VARCHAR(32) NOT NULL DEFAULT 'unemployed',
    `job_grade` TINYINT UNSIGNED NOT NULL DEFAULT 0,
    `position` LONGTEXT DEFAULT NULL,
    `metadata` LONGTEXT DEFAULT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_ed_players_license` (`license`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
