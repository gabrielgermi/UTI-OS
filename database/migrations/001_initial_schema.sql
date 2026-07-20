-- UTI OS — Migration 001: Schema inicial (Etapa 1)
-- Multi-tenant, multi-unidade, auditoria desde o dia 1

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ============================================================
-- ENUMS
-- ============================================================

CREATE TYPE tenant_status AS ENUM ('active', 'suspended', 'trial');
CREATE TYPE unit_type AS ENUM ('uti', 'uco', 'enfermaria', 'other');
CREATE TYPE user_status AS ENUM ('active', 'inactive', 'pending');
CREATE TYPE audit_action AS ENUM ('create', 'read', 'update', 'delete', 'login', 'logout', 'export', 'transfer');
CREATE TYPE bed_status AS ENUM ('available', 'occupied', 'blocked', 'maintenance');
CREATE TYPE patient_status AS ENUM ('admitted', 'transfer_pending', 'discharged', 'deceased');

-- ============================================================
-- TENANTS (Hospitais)
-- ============================================================

CREATE TABLE tenants (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name            VARCHAR(255) NOT NULL,
    slug            VARCHAR(100) NOT NULL UNIQUE,
    cnpj            VARCHAR(18),
    status          tenant_status NOT NULL DEFAULT 'trial',
    settings        JSONB NOT NULL DEFAULT '{}',
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ
);

CREATE INDEX idx_tenants_slug ON tenants(slug) WHERE deleted_at IS NULL;
CREATE INDEX idx_tenants_status ON tenants(status) WHERE deleted_at IS NULL;

-- ============================================================
-- UNITS (Unidades hospitalares)
-- ============================================================

CREATE TABLE units (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    tenant_id       UUID NOT NULL REFERENCES tenants(id),
    name            VARCHAR(255) NOT NULL,
    slug            VARCHAR(100) NOT NULL,
    type            unit_type NOT NULL DEFAULT 'uti',
    floor           VARCHAR(50),
    bed_capacity    INTEGER NOT NULL DEFAULT 0,
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    settings        JSONB NOT NULL DEFAULT '{}',
    display_order   INTEGER NOT NULL DEFAULT 0,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ,
    UNIQUE(tenant_id, slug)
);

CREATE INDEX idx_units_tenant ON units(tenant_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_units_active ON units(tenant_id, is_active) WHERE deleted_at IS NULL;

-- ============================================================
-- ROLES & PERMISSIONS (RBAC)
-- ============================================================

CREATE TABLE roles (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    tenant_id       UUID NOT NULL REFERENCES tenants(id),
    name            VARCHAR(100) NOT NULL,
    slug            VARCHAR(100) NOT NULL,
    description     TEXT,
    is_system       BOOLEAN NOT NULL DEFAULT FALSE,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE(tenant_id, slug)
);

CREATE TABLE permissions (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    module          VARCHAR(100) NOT NULL,
    action          VARCHAR(100) NOT NULL,
    description     TEXT,
    UNIQUE(module, action)
);

CREATE TABLE role_permissions (
    role_id         UUID NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
    permission_id   UUID NOT NULL REFERENCES permissions(id) ON DELETE CASCADE,
    PRIMARY KEY (role_id, permission_id)
);

-- ============================================================
-- USERS
-- ============================================================

CREATE TABLE users (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    tenant_id       UUID NOT NULL REFERENCES tenants(id),
    firebase_uid    VARCHAR(128) UNIQUE,
    email           VARCHAR(255) NOT NULL,
    full_name       VARCHAR(255) NOT NULL,
    professional_id VARCHAR(50),
    role_id         UUID NOT NULL REFERENCES roles(id),
    status          user_status NOT NULL DEFAULT 'pending',
    avatar_url      TEXT,
    preferences     JSONB NOT NULL DEFAULT '{}',
    last_login_at   TIMESTAMPTZ,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ,
    UNIQUE(tenant_id, email)
);

CREATE INDEX idx_users_tenant ON users(tenant_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_users_firebase ON users(firebase_uid) WHERE firebase_uid IS NOT NULL;
CREATE INDEX idx_users_email ON users(tenant_id, email) WHERE deleted_at IS NULL;

CREATE TABLE user_unit_assignments (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id         UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    unit_id         UUID NOT NULL REFERENCES units(id) ON DELETE CASCADE,
    is_primary      BOOLEAN NOT NULL DEFAULT FALSE,
    assigned_at     TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE(user_id, unit_id)
);

CREATE INDEX idx_user_units_user ON user_unit_assignments(user_id);
CREATE INDEX idx_user_units_unit ON user_unit_assignments(unit_id);

-- ============================================================
-- BEDS (Leitos)
-- ============================================================

CREATE TABLE beds (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    unit_id         UUID NOT NULL REFERENCES units(id),
    code            VARCHAR(20) NOT NULL,
    status          bed_status NOT NULL DEFAULT 'available',
    room            VARCHAR(50),
    notes           TEXT,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ,
    UNIQUE(unit_id, code)
);

CREATE INDEX idx_beds_unit ON beds(unit_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_beds_status ON beds(unit_id, status) WHERE deleted_at IS NULL;

-- ============================================================
-- PATIENTS (Core — expandido nas próximas etapas)
-- ============================================================

CREATE TABLE patients (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    tenant_id       UUID NOT NULL REFERENCES tenants(id),
    current_unit_id UUID REFERENCES units(id),
    current_bed_id  UUID REFERENCES beds(id),
    medical_record  VARCHAR(50),
    full_name       VARCHAR(255) NOT NULL,
    birth_date      DATE,
    gender          VARCHAR(20),
    cpf_hash        VARCHAR(64),
    status          patient_status NOT NULL DEFAULT 'admitted',
    allergies       JSONB NOT NULL DEFAULT '[]',
    metadata        JSONB NOT NULL DEFAULT '{}',
    admitted_at     TIMESTAMPTZ,
    discharged_at   TIMESTAMPTZ,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ
);

CREATE INDEX idx_patients_tenant ON patients(tenant_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_patients_unit ON patients(current_unit_id, status) WHERE deleted_at IS NULL;
CREATE INDEX idx_patients_bed ON patients(current_bed_id) WHERE current_bed_id IS NOT NULL;
CREATE INDEX idx_patients_name ON patients(tenant_id, full_name) WHERE deleted_at IS NULL;

-- ============================================================
-- PATIENT UNIT HISTORY (Transferências — Etapa 7)
-- ============================================================

CREATE TABLE patient_unit_history (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    patient_id      UUID NOT NULL REFERENCES patients(id),
    from_unit_id    UUID REFERENCES units(id),
    to_unit_id      UUID NOT NULL REFERENCES units(id),
    from_bed_id     UUID REFERENCES beds(id),
    to_bed_id       UUID REFERENCES beds(id),
    transferred_by  UUID REFERENCES users(id),
    accepted_by     UUID REFERENCES users(id),
    reason          TEXT,
    transferred_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_patient_unit_history_patient ON patient_unit_history(patient_id);

-- ============================================================
-- AUDIT LOGS (LGPD — imutável)
-- ============================================================

CREATE TABLE audit_logs (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    tenant_id       UUID NOT NULL REFERENCES tenants(id),
    user_id         UUID REFERENCES users(id),
    unit_id         UUID REFERENCES units(id),
    action          audit_action NOT NULL,
    resource_type   VARCHAR(100) NOT NULL,
    resource_id     UUID,
    metadata        JSONB NOT NULL DEFAULT '{}',
    ip_address      INET,
    user_agent      TEXT,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_audit_tenant_date ON audit_logs(tenant_id, created_at DESC);
CREATE INDEX idx_audit_user ON audit_logs(user_id, created_at DESC);
CREATE INDEX idx_audit_resource ON audit_logs(resource_type, resource_id);

-- Particionamento futuro por mês quando escala exigir
-- CREATE TABLE audit_logs_2026_07 PARTITION OF audit_logs FOR VALUES FROM ('2026-07-01') TO ('2026-08-01');

-- ============================================================
-- UPDATED_AT TRIGGER
-- ============================================================

CREATE OR REPLACE FUNCTION set_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_tenants_updated BEFORE UPDATE ON tenants FOR EACH ROW EXECUTE FUNCTION set_updated_at();
CREATE TRIGGER trg_units_updated BEFORE UPDATE ON units FOR EACH ROW EXECUTE FUNCTION set_updated_at();
CREATE TRIGGER trg_users_updated BEFORE UPDATE ON users FOR EACH ROW EXECUTE FUNCTION set_updated_at();
CREATE TRIGGER trg_beds_updated BEFORE UPDATE ON beds FOR EACH ROW EXECUTE FUNCTION set_updated_at();
CREATE TRIGGER trg_patients_updated BEFORE UPDATE ON patients FOR EACH ROW EXECUTE FUNCTION set_updated_at();
CREATE TRIGGER trg_roles_updated BEFORE UPDATE ON roles FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- ============================================================
-- ROW LEVEL SECURITY (preparação multi-tenant)
-- ============================================================

ALTER TABLE tenants ENABLE ROW LEVEL SECURITY;
ALTER TABLE units ENABLE ROW LEVEL SECURITY;
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE patients ENABLE ROW LEVEL SECURITY;
ALTER TABLE audit_logs ENABLE ROW LEVEL SECURITY;

-- Policies serão configuradas via Supabase / application layer na Etapa 2
