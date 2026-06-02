# Sistema de Gerenciamento de Tarefas

Este é um sistema simples de gerenciamento de tarefas desenvolvido com JavaServer Faces (JSF), JavaServer Pages (JSP) e PostgreSQL. Ele permite aos usuários criar, ler, atualizar e excluir (CRUD) tarefas, categorias e usuários.

## Funcionalidades

*   **Gerenciamento de Tarefas:** Crie, visualize, edite e exclua tarefas com título, descrição, data de vencimento, status, prioridade, categoria e usuário responsável.
*   **Gerenciamento de Categorias:** Adicione, visualize, edite e remova categorias para organizar suas tarefas.
*   **Gerenciamento de Usuários:** Cadastre e gerencie usuários que podem ser atribuídos às tarefas.



## Estrutura do Projeto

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
│   │       ├── resources/          # CSS, JS, Imagens (se houver)
│   │       ├── index.xhtml         # Página principal (JSF)
│   │       ├── tasks.xhtml         # Formulário CRUD de Tarefas
│   │       ├── categories.xhtml    # Formulário CRUD de Categorias
│   │       └── users.xhtml         # Formulário CRUD de Usuários
├── database_schema.sql             # Script de criação do banco de dados
└── README.md
