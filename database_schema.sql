-- Script SQL para o Banco de Dados: Sistema de Gerenciamento de Tarefas
-- Banco de Dados: task_manager_db

-- 1. Criação da Tabela de Categorias
CREATE TABLE IF NOT EXISTS categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

-- 2. Criação da Tabela de Usuários
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(150) NOT NULL
);

-- 3. Criação da Tabela de Tarefas
CREATE TABLE IF NOT EXISTS tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    due_date DATE,
    status VARCHAR(20) DEFAULT 'Pendente' CHECK (status IN ('Pendente', 'Em Andamento', 'Concluída')),
    priority VARCHAR(20) DEFAULT 'Média' CHECK (priority IN ('Baixa', 'Média', 'Alta')),
    category_id INTEGER REFERENCES categories(id) ON DELETE SET NULL,
    user_id INTEGER REFERENCES users(id) ON DELETE SET NULL
);

-- 4. Inserção de dados iniciais para teste (opcional)

-- Inserindo categorias iniciais
INSERT INTO categories (name, description) VALUES ('Trabalho', 'Tarefas relacionadas ao ambiente profissional');
INSERT INTO categories (name, description) VALUES ('Pessoal', 'Tarefas de cunho pessoal e cotidiano');
INSERT INTO categories (name, description) VALUES ('Estudos', 'Tarefas ligadas a cursos, faculdade e aprendizado');

-- Inserindo usuários iniciais
INSERT INTO users (username, password, email, full_name) VALUES ('admin', 'admin123', 'admin@taskmanager.com', 'Administrador do Sistema');
INSERT INTO users (username, password, email, full_name) VALUES ('joao_silva', 'senha456', 'joao.silva@email.com', 'João da Silva');

-- Inserindo tarefas iniciais
INSERT INTO tasks (title, description, due_date, status, priority, category_id, user_id) 
VALUES ('Finalizar relatório mensal', 'Concluir o relatório de vendas do mês de maio.', '2026-06-10', 'Em Andamento', 'Alta', 1, 1);

INSERT INTO tasks (title, description, due_date, status, priority, category_id, user_id) 
VALUES ('Comprar mantimentos', 'Comprar frutas, legumes e itens de limpeza.', '2026-06-05', 'Pendente', 'Média', 2, 2);

INSERT INTO tasks (title, description, due_date, status, priority, category_id, user_id) 
VALUES ('Estudar JSF e JSP', 'Ler a documentação oficial e praticar com exemplos.', '2026-06-15', 'Pendente', 'Média', 3, 1);
