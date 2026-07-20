-- Seed 002: Usuários demo com PIN (1234) para autenticação contextual

INSERT INTO users (id, tenant_id, firebase_uid, email, full_name, professional_id, role_id, status, pin_hash) VALUES
    (
        'd0000000-0000-4000-8000-000000000001',
        'a0000000-0000-4000-8000-000000000001',
        NULL,
        'admin@demo.hospital',
        'Admin Demo',
        'ADM001',
        'c0000000-0000-4000-8000-000000000001',
        'active',
        crypt('1234', gen_salt('bf', 10))
    ),
    (
        'd0000000-0000-4000-8000-000000000002',
        'a0000000-0000-4000-8000-000000000001',
        NULL,
        'medico@demo.hospital',
        'Dr. Carlos Silva',
        'CRM 123456',
        'c0000000-0000-4000-8000-000000000002',
        'active',
        crypt('1234', gen_salt('bf', 10))
    ),
    (
        'd0000000-0000-4000-8000-000000000003',
        'a0000000-0000-4000-8000-000000000001',
        NULL,
        'enfermeiro@demo.hospital',
        'Enf. Ana Oliveira',
        'COREN 654321',
        'c0000000-0000-4000-8000-000000000003',
        'active',
        crypt('1234', gen_salt('bf', 10))
    ),
    (
        'd0000000-0000-4000-8000-000000000004',
        'a0000000-0000-4000-8000-000000000001',
        NULL,
        'tecnico@demo.hospital',
        'Téc. Paulo Santos',
        'COREN 789012',
        'c0000000-0000-4000-8000-000000000004',
        'active',
        crypt('1234', gen_salt('bf', 10))
    )
ON CONFLICT (tenant_id, email) DO NOTHING;

-- Atribuições de unidade
INSERT INTO user_unit_assignments (user_id, unit_id, is_primary) VALUES
    ('d0000000-0000-4000-8000-000000000001', 'b0000000-0000-4000-8000-000000000001', TRUE),
    ('d0000000-0000-4000-8000-000000000002', 'b0000000-0000-4000-8000-000000000001', TRUE),
    ('d0000000-0000-4000-8000-000000000002', 'b0000000-0000-4000-8000-000000000002', FALSE),
    ('d0000000-0000-4000-8000-000000000003', 'b0000000-0000-4000-8000-000000000001', TRUE),
    ('d0000000-0000-4000-8000-000000000003', 'b0000000-0000-4000-8000-000000000003', FALSE),
    ('d0000000-0000-4000-8000-000000000004', 'b0000000-0000-4000-8000-000000000001', TRUE)
ON CONFLICT (user_id, unit_id) DO NOTHING;
