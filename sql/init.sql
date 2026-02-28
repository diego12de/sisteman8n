-- ============================================================
-- Enjambre SDR - Schema PostgreSQL
-- Base de datos creada automáticamente por Docker (POSTGRES_DB)
-- Este script solo crea las tablas iniciales.
-- ============================================================

CREATE TABLE IF NOT EXISTS leads (
    id              SERIAL PRIMARY KEY,
    dominio         VARCHAR(255) NOT NULL,
    url_scrapeada   VARCHAR(500),
    puntuacion      INTEGER CHECK (puntuacion BETWEEN 0 AND 100),
    icebreaker      TEXT,
    diagnostico_tecnico TEXT,
    texto_bruto     TEXT,
    estado_sdr      VARCHAR(50) DEFAULT 'Pendiente',  -- Pendiente, Contactado, Descartado
    fecha_captura   TIMESTAMPTZ DEFAULT NOW(),
    notas_director  TEXT
);

-- Índice para búsquedas rápidas por dominio y estado
CREATE INDEX IF NOT EXISTS idx_leads_dominio ON leads(dominio);
CREATE INDEX IF NOT EXISTS idx_leads_estado ON leads(estado_sdr);
