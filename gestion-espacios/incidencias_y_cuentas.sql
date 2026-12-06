ALTER TABLE usuarios
    ADD COLUMN IF NOT EXISTS estado_cuenta ENUM('activa','pendiente','desactivada') NOT NULL DEFAULT 'activa',
    ADD COLUMN IF NOT EXISTS especialidad VARCHAR(150) NULL;

ALTER TABLE incidencias
    MODIFY COLUMN estado ENUM('Pendiente','Asignada','En Proceso','Finalizada','Rechazada','Cancelada') DEFAULT 'Pendiente',
    ADD COLUMN IF NOT EXISTS motivo_cancelacion VARCHAR(500) NULL,
    ADD COLUMN IF NOT EXISTS prioridad_validada ENUM('Baja','Media','Alta','Urgente') NULL,
    ADD COLUMN IF NOT EXISTS prioridad_validada_por INT NULL,
    ADD COLUMN IF NOT EXISTS prioridad_validada_en DATETIME(6) NULL;