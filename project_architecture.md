# Arquitetura e Estrutura do Projeto: Sistema de Gerenciamento de Tarefas

## 1. Visão Geral

Este documento descreve a arquitetura e a estrutura do projeto para um Sistema de Gerenciamento de Tarefas, desenvolvido com PostgreSQL, JSF (JavaServer Faces) e JSP (JavaServer Pages). O sistema permitirá a criação, leitura, atualização e exclusão (CRUD) de tarefas e suas entidades relacionadas.


## 2. Estrutura do Projeto (Maven Standard)

```
task_management_system/
├── pom.xml
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/
│   │   │       └── taskmanager/
│   │   │           ├── model/          # Entidades JPA (Task, Category, User)
│   │   │           ├── dao/            # Data Access Objects (CRUD operations)
│   │   │           ├── util/           # Utilitários (ex: conexão com DB)
│   │   │           └── bean/           # Managed Beans (JSF Backing Beans)
│   │   └── webapp/
│   │       ├── WEB-INF/
│   │       │   ├── faces-config.xml    # Configuração JSF
│   │       │   ├── web.xml             # Descritor de deploy da aplicação web
│   │       │   └── templates/          # Templates para layout (se aplicável)
│   │       ├── resources/          # CSS, JS, Imagens
│   │       ├── index.xhtml         # Página principal (JSF)
│   │       ├── tasks.xhtml         # Formulário CRUD de Tarefas
│   │       ├── categories.xhtml    # Formulário CRUD de Categorias
│   │       └── users.xhtml         # Formulário CRUD de Usuários
│   └── test/
│       └── java/
│           └── com/
│               └── taskmanager/
│                   └── ...           # Testes unitários (opcional)
└── README.md
```

## 3. Entidades Principais

Para um Sistema de Gerenciamento de Tarefas, as seguintes entidades são consideradas principais:

### 3.1. Task (Tarefa)

*   **ID:** Chave primária (UUID ou SERIAL)
*   **Título:** Nome da tarefa (String)
*   **Descrição:** Detalhes da tarefa (String, opcional)
*   **Data de Criação:** Timestamp da criação da tarefa
*   **Data de Vencimento:** Data limite para a tarefa (Date, opcional)
*   **Status:** (Pendente, Em Andamento, Concluída) (Enum ou String)
*   **Prioridade:** (Baixa, Média, Alta) (Enum ou String)
*   **Categoria:** Referência à entidade `Category` (Chave estrangeira)
*   **Usuário Responsável:** Referência à entidade `User` (Chave estrangeira, opcional)

### 3.2. Category (Categoria)

*   **ID:** Chave primária (UUID ou SERIAL)
*   **Nome:** Nome da categoria (String)
*   **Descrição:** Descrição da categoria (String, opcional)

### 3.3. User (Usuário)

*   **ID:** Chave primária (UUID ou SERIAL)
*   **Nome de Usuário:** (String, único)
*   **Senha:** (String, hash)
*   **Email:** (String, único)
*   **Nome Completo:** (String)

## 4. Formulários CRUD

*   **Formulário Principal:** `index.xhtml`
*   **Formulários CRUD:**
    *   `tasks.xhtml`: Para gerenciar tarefas (criar, listar, editar, excluir).
    *   `categories.xhtml`: Para gerenciar categorias.
    *   `users.xhtml`: Para gerenciar usuários.

