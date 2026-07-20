-- Seed 001: Tenant demo + unidades padrão + roles + permissões base

INSERT INTO tenants (id, name, slug, status, settings)
VALUES (
    'a0000000-0000-4000-8000-000000000001',
    'Hospital Demo',
    'hospital-demo',
    'active',
    '{"timezone": "America/Sao_Paulo", "locale": "pt-BR"}'
);

-- Unidades padrão do sistema
INSERT INTO units (id, tenant_id, name, slug, type, floor, bed_capacity, display_order) VALUES
    ('b0000000-0000-4000-8000-000000000001', 'a0000000-0000-4000-8000-000000000001', 'UTI Cardio', 'uti-cardio', 'uti', '2º Andar', 12, 1),
    ('b0000000-0000-4000-8000-000000000002', 'a0000000-0000-4000-8000-000000000001', 'UTI Neuro', 'uti-neuro', 'uti', '3º Andar', 10, 2),
    ('b0000000-0000-4000-8000-000000000003', 'a0000000-0000-4000-8000-000000000001', 'UCO Térreo', 'uco-terreo', 'uco', 'Térreo', 8, 3),
    ('b0000000-0000-4000-8000-000000000004', 'a0000000-0000-4000-8000-000000000001', 'UCO Primeiro Andar', 'uco-1-andar', 'uco', '1º Andar', 8, 4),
    ('b0000000-0000-4000-8000-000000000005', 'a0000000-0000-4000-8000-000000000001', 'Clínica de Enfermaria', 'clinica-enfermaria', 'enfermaria', '4º Andar', 30, 5);

-- Leitos exemplo — UTI Cardio (12 leitos)
INSERT INTO beds (unit_id, code, status, room)
SELECT 'b0000000-0000-4000-8000-000000000001', 'C' || LPAD(n::text, 2, '0'), 'available', 'Sala ' || ((n - 1) / 4 + 1)
FROM generate_series(1, 12) AS n;

-- Permissões base do sistema
INSERT INTO permissions (module, action, description) VALUES
    ('dashboard', 'view', 'Visualizar dashboard da unidade'),
    ('patients', 'view', 'Visualizar pacientes'),
    ('patients', 'create', 'Cadastrar pacientes'),
    ('patients', 'update', 'Editar dados do paciente'),
    ('patients', 'transfer', 'Transferir paciente entre unidades'),
    ('shift_handoff', 'view', 'Visualizar passagem de plantão'),
    ('shift_handoff', 'create', 'Criar passagem de plantão'),
    ('shift_handoff', 'sign', 'Assinar passagem de plantão'),
    ('medications', 'view', 'Visualizar medicamentos'),
    ('medications', 'prescribe', 'Prescrever medicamentos'),
    ('exams', 'view', 'Visualizar exames'),
    ('exams', 'upload', 'Upload de exames'),
    ('admin', 'users', 'Gerenciar usuários'),
    ('admin', 'settings', 'Configurações do hospital'),
    ('audit', 'view', 'Visualizar logs de auditoria');

-- Roles padrão
INSERT INTO roles (id, tenant_id, name, slug, description, is_system) VALUES
    ('c0000000-0000-4000-8000-000000000001', 'a0000000-0000-4000-8000-000000000001', 'Administrador', 'admin', 'Acesso total ao sistema', TRUE),
    ('c0000000-0000-4000-8000-000000000002', 'a0000000-0000-4000-8000-000000000001', 'Médico', 'medico', 'Médico assistencial', TRUE),
    ('c0000000-0000-4000-8000-000000000003', 'a0000000-0000-4000-8000-000000000001', 'Enfermeiro', 'enfermeiro', 'Enfermeiro assistencial', TRUE),
    ('c0000000-0000-4000-8000-000000000004', 'a0000000-0000-4000-8000-000000000001', 'Técnico de Enfermagem', 'tecnico', 'Técnico assistencial', TRUE),
    ('c0000000-0000-4000-8000-000000000005', 'a0000000-0000-4000-8000-000000000001', 'Gestor', 'gestor', 'Gestão e indicadores', TRUE);

-- Admin recebe todas as permissões
INSERT INTO role_permissions (role_id, permission_id)
SELECT 'c0000000-0000-4000-8000-000000000001', id FROM permissions;

-- Médico
INSERT INTO role_permissions (role_id, permission_id)
SELECT 'c0000000-0000-4000-8000-000000000002', id FROM permissions
WHERE (module, action) IN (
    ('dashboard', 'view'), ('patients', 'view'), ('patients', 'create'), ('patients', 'update'),
    ('patients', 'transfer'), ('shift_handoff', 'view'), ('shift_handoff', 'create'), ('shift_handoff', 'sign'),
    ('medications', 'view'), ('medications', 'prescribe'), ('exams', 'view'), ('exams', 'upload')
);

-- Enfermeiro
INSERT INTO role_permissions (role_id, permission_id)
SELECT 'c0000000-0000-4000-8000-000000000003', id FROM permissions
WHERE (module, action) IN (
    ('dashboard', 'view'), ('patients', 'view'), ('patients', 'update'), ('patients', 'transfer'),
    ('shift_handoff', 'view'), ('shift_handoff', 'create'), ('shift_handoff', 'sign'),
    ('medications', 'view'), ('exams', 'view'), ('exams', 'upload')
);

-- Técnico (leitura)
INSERT INTO role_permissions (role_id, permission_id)
SELECT 'c0000000-0000-4000-8000-000000000004', id FROM permissions
WHERE (module, action) IN (
    ('dashboard', 'view'), ('patients', 'view'), ('shift_handoff', 'view'), ('medications', 'view'), ('exams', 'view')
);

-- Gestor
INSERT INTO role_permissions (role_id, permission_id)
SELECT 'c0000000-0000-4000-8000-000000000005', id FROM permissions
WHERE module IN ('dashboard', 'patients', 'shift_handoff', 'audit') OR (module = 'admin' AND action = 'settings');
