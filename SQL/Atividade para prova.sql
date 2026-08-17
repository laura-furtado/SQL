INSERT INTO instrutor (nome, cref, telefone, modalidade_id) VALUES
    ('Carlos Menezes', 'CREF-001', '9911-2233', 1),
    ('Ana Beatriz',    'CREF-002', '9944-5566', 2),
    ('Pedro Alves',    'CREF-003', '9977-8899', 3);

INSERT INTO aluno (nome, cpf, email, telefone, data_nascimento) VALUES
    ('João Silva',    '111.222.333-44', 'joao@email.com',    '9800-0001', '1995-03-10'),
    ('Maria Souza',   '222.333.444-55', 'maria@email.com',   '9800-0002', '2000-07-22'),
    ('Lucas Ferreira','333.444.555-66', 'lucas@email.com',   '9800-0003', '1988-11-05');

INSERT INTO aula (dia_semana, horario_inicio, duracao_min, capacidade, instrutor_id, modalidade_id) VALUES
    ('Segunda', '07:00:00', 60, 20, 1, 1),
    ('Quarta',  '09:00:00', 50, 15, 2, 2),
    ('Sexta',   '18:00:00', 45, 25, 3, 3);

INSERT INTO matricula (data_inscricao, status_matricula, aluno_id, aula_id) VALUES
    ('2026-01-05', 'ATIVA',     1, 1),
    ('2026-01-06', 'ATIVA',     2, 2),
    ('2026-01-07', 'CANCELADA', 3, 3);

INSERT INTO mensalidade (data_pagamento, valor_pago, mes_referencia, forma_pagamento, aluno_id) VALUES
    ('2026-06-01', 120.00, '2026-06', 'PIX',    1),
    ('2026-06-03', 90.00, '2026-06', 'boleto', 2),
    ('2026-06-05', 120.00, '2026-06', 'débito', 3);

select * from mensalidade