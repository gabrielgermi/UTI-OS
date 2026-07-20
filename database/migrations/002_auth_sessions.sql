-- UTI OS — Migration 002: Autenticação contextual (Etapa 2)

ALTER TABLE users
    ADD COLUMN IF NOT EXISTS pin_hash VARCHAR(255),
    ADD COLUMN IF NOT EXISTS pin_attempts INTEGER NOT NULL DEFAULT 0,
    ADD COLUMN IF NOT EXISTS pin_locked_until TIMESTAMPTZ;

CREATE TABLE IF NOT EXISTS auth_sessions (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    tenant_id           UUID NOT NULL REFERENCES tenants(id),
    unit_id             UUID REFERENCES units(id),
    token_hash          VARCHAR(64) NOT NULL UNIQUE,
    verified_until      TIMESTAMPTZ,
    expires_at          TIMESTAMPTZ NOT NULL,
    last_activity_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    ip_address          INET,
    user_agent          TEXT,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_auth_sessions_token ON auth_sessions(token_hash);
CREATE INDEX idx_auth_sessions_user ON auth_sessions(user_id, expires_at DESC);
CREATE INDEX idx_auth_sessions_expires ON auth_sessions(expires_at);

-- Sync tracking: PostgreSQL → Firestore
CREATE TABLE IF NOT EXISTS firestore_sync_log (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    resource_type   VARCHAR(100) NOT NULL,
    resource_id     UUID NOT NULL,
    synced_at       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    status          VARCHAR(20) NOT NULL DEFAULT 'success',
    error_message   TEXT
);

CREATE INDEX idx_firestore_sync_resource ON firestore_sync_log(resource_type, resource_id);
