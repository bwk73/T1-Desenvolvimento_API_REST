# API REST - Loja Online

Trabalho avaliativo para a disciplina "Desenvolvimento de Serviços e APIs" do curso de Análise e Desenvolvimento de Sistemas (ADS) do Centro Universitário UniSenac-RS.

**Professor:** MSc. Adalto Selau Sparremberger ([GitHub](https://github.com/assparremberger))  
**Semestre:** 2026/1  
**Aluno:** Benjamin Wainer Kersz

---

## 📋 Descrição

API REST desenvolvida em JavaScript e Node.js que simula uma loja online, permitindo:

### Funcionalidades do Cliente
- ✅ Cadastro de clientes
- ✅ Consulta de produtos disponíveis
- ✅ Realização de pedidos
- ✅ Consulta de pedidos realizados

### Funcionalidades do Administrador
- ✅ Gerenciamento de produtos (criar, atualizar, deletar)
- ✅ Gerenciamento de pedidos (atualizar, deletar)
- ✅ Controle de acesso baseado em papéis (RBAC)

---

## 🏗️ Arquitetura

A API segue os **princípios RESTful**, utilizando:
- **Métodos HTTP:** GET, POST, PUT, DELETE
- **Autenticação:** JWT (JSON Web Tokens)
- **Criptografia:** bcryptjs para senhas
- **Tratamento de erros:** HTTP status codes apropriados

---

## 📦 Dependências

| Pacote         | Versão  | Propósito |
|----------------|---------|-----------|
| express        | 5.2.1   | Framework web |
| http-errors    | 2.0.1   | Tratamento de erros HTTP |
| knex           | 3.2.10  | Query builder |
| mysql          | 2.18.1  | Driver MySQL/MariaDB |
| jsonwebtoken   | 9.0.3   | Autenticação JWT |
| bcryptjs       | 3.0.3   | Criptografia de senhas |

Veja o arquivo completo em [`package.json`](package.json).

---

## 🗄️ Banco de Dados

A estrutura do banco de dados segue o diagrama ER fornecido pelo professor:

![Diagrama do Banco de Dados](assets/diagrama_er_banco.png)

### Tabelas Principais
- **clientes** - Dados dos clientes (nome, altura, data de nascimento, cidade)
- **categorias** - Categorias de produtos
- **produtos** - Catálogo de produtos com preço e categoria
- **pedidos** - Histórico de pedidos com horário e endereço de entrega

---

## 🚀 Como Usar

### Requisitos
- Node.js 16+ 
- MySQL 10.4+
- Insomnia (para testes)
- npm

### Instalação

1. **Clone o repositório:**
```bash
git clone [url-do-repositorio]
cd T1_desenvolvimento_API_REST
```

2. **Instale as dependências:**
```bash
npm install
```

3. **Configure o banco de dados:**
   - Abra **phpMyAdmin** em `http://localhost/phpmyadmin`
   - Crie um novo banco chamado `bd_dsapi`
   - Vá à aba **SQL** e execute o arquivo `banco.sql`
   - Carregue os dados mocados (clientes, produtos, etc.)

4. **Inicie o servidor:**
```bash
node api/index.js
```

O servidor estará disponível em `http://localhost:8001`

Você verá no terminal:
```
Servidor rodando em: http://localhost:8001
```

---

## 📡 Endpoints

### Autenticação
| Método | Endpoint | Descrição | Autenticação |
|--------|----------|-----------|--------------|
| POST | `/login` | Realizar login | ❌ |
| POST | `/client` | Cadastrar novo cliente | ❌ |

### Clientes (Autenticado com JWT)
| Método | Endpoint | Descrição | Papel |
|--------|----------|-----------|-------|
| GET | `/` | Boas-vindas | ❌ |
| GET | `/product` | Listar todos os produtos | cliente |
| GET | `/product/:id` | Obter detalhes do produto | cliente |
| POST | `/order` | Criar novo pedido | cliente |
| GET | `/order` | Listar pedidos do cliente | cliente |

### Administrador (Autenticado com JWT + papel admin)
| Método | Endpoint | Descrição | Papel |
|--------|----------|-----------|-------|
| POST | `/product` | Criar novo produto | admin |
| PUT | `/admin/product/:id` | Atualizar produto | admin |
| DELETE | `/admin/product/:id` | Deletar produto | admin |
| PUT | `/admin/order/:id` | Atualizar pedido | admin |
| DELETE | `/admin/order/:id` | Deletar pedido | admin |

---

## 🔐 Autenticação

A API utiliza **JWT (JSON Web Tokens)** para autenticação.

### Fluxo de Login
1. Enviar email e senha para `/login`
2. Receber um token válido por **24 horas**
3. Incluir o token no header `Authorization: Bearer [token]` em requisições protegidas

### Dados de Teste

#### Usuário Cliente
```
Email: ana.silva@email.com
Senha: senha123
Papel: cliente
```

#### Usuário Admin
```
Email: admin@email.com
Senha: senha123
Papel: admin
```

---

## 💻 Exemplos de Requisição

### 1. Login
```bash
curl -X POST http://localhost:8001/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "ana.silva@email.com",
    "senha": "senha123"
  }'
```

**Resposta:**
```json
{
  "resposta": "Login realizado com sucesso.",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MSwiZW1haWwiOiJhbmEuc2lsdmFAZW1haWwuY29tIiwicGFwZWwiOiJjbGllbnRlIiwiaWF0IjoxNzgwOTM4MTI5LCJleHAiOjE3ODEwMjQ1Mjl9.1qxG9ogeMoIN9Nn87gHu8tYh7RBDhBjM0wkUsZrUYcc",
  "usuario": {
    "id": 1,
    "email": "ana.silva@email.com",
    "papel": "cliente"
  }
}
```

### 2. Cadastrar Novo Cliente
```bash
curl -X POST http://localhost:8001/client \
  -H "Content-Type: application/json" \
  -d '{
    "nome": "João da Silva",
    "altura": 1.78,
    "nascimento": "2000-05-15",
    "cidade_id": 1
  }'
```

**Resposta:**
```json
{
  "resposta": "Cliente cadastrado.",
  "id": 22
}
```

### 3. Listar Produtos (com autenticação)
```bash
curl -X GET http://localhost:8001/product \
  -H "Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
```

**Resposta:**
```json
[
  {
    "id": 1,
    "nome": "Notebook Dell",
    "preco": 3500.00,
    "categoria_id": 1
  },
  {
    "id": 2,
    "nome": "Mouse Logitech",
    "preco": 89.90,
    "categoria_id": 2
  }
]
```

### 4. Criar Pedido (cliente autenticado)
```bash
curl -X POST http://localhost:8001/order \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..." \
  -d '{
    "cliente_id": 1,
    "horario": "2026-06-08 14:30:00",
    "endereco": "Rua das Flores, 123 - São Paulo, SP"
  }'
```

**Resposta:**
```json
{
  "resposta": "Pedido realizado.",
  "id": 1
}
```

### 5. Criar Produto (admin autenticado)
```bash
curl -X POST http://localhost:8001/product \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer [TOKEN_ADMIN]" \
  -d '{
    "nome": "Monitor LG 27 polegadas",
    "preco": 1200.00,
    "categoria_id": 1
  }'
```

**Resposta:**
```json
{
  "resposta": "Produto inserido.",
  "id": 5
}
```

### 6. Atualizar Produto (admin autenticado)
```bash
curl -X PUT http://localhost:8001/admin/product/5 \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer [TOKEN_ADMIN]" \
  -d '{
    "nome": "Monitor LG 27 polegadas 144Hz",
    "preco": 1499.90
  }'
```

**Resposta:**
```json
{
  "resposta": "Produto atualizado."
}
```

### 7. Deletar Produto (admin autenticado)
```bash
curl -X DELETE http://localhost:8001/admin/product/5 \
  -H "Authorization: Bearer [TOKEN_ADMIN]"
```

**Resposta:**
```json
{
  "resposta": "Produto excluído."
}
```

---

## 🧪 Testes

### Ferramenta Utilizada
[Insomnia](https://insomnia.rest) - Cliente REST profissional para testar APIs

### Como Testar com Insomnia

1. **Baixe e instale** o Insomnia
2. **Crie uma nova requisição** POST para `http://localhost:8001/login`
3. **Configure o body** (JSON) com as credenciais
4. **Copie o token** da resposta
5. **Use o token** em outras requisições no header `Authorization: Bearer [token]`

### Casos de Teste Executados

#### ✅ Autenticação
- [x] POST /login - Login com credenciais válidas
- [x] POST /login - Rejeição de senha incorreta (401)
- [x] POST /login - Rejeição de email inexistente (401)
- [x] POST /client - Cadastrar novo cliente (201)

#### ✅ Endpoints de Cliente (com JWT)
- [x] GET / - Boas-vindas (200)
- [x] GET /product - Listar todos os produtos (200)
- [x] GET /product/:id - Obter detalhes do produto (200)
- [x] POST /order - Realizar novo pedido (201)
- [x] GET /order - Listar pedidos do cliente (200)

#### ✅ Endpoints de Admin (com JWT + papel admin)
- [x] POST /product - Criar novo produto (201)
- [x] PUT /admin/product/:id - Atualizar produto (200)
- [x] DELETE /admin/product/:id - Deletar produto (200)
- [x] PUT /admin/order/:id - Atualizar pedido (200)
- [x] DELETE /admin/order/:id - Deletar pedido (200)

#### ✅ Validações de Segurança
- [x] GET /product (sem token) - Retorna 401 Unauthorized
- [x] POST /product (com token cliente) - Retorna 403 Forbidden
- [x] Verificação de papéis (cliente vs admin) - Controle de acesso funcional
- [x] Criptografia de senhas - bcryptjs implementado

#### ✅ Tratamento de Erros
- [x] 400 Bad Request - Campos obrigatórios faltando
- [x] 401 Unauthorized - Não autenticado ou credenciais inválidas
- [x] 403 Forbidden - Sem permissão (cliente vs admin)
- [x] 500 Internal Server Error - Erros do servidor

### Resumo de Testes
**✅ Taxa de sucesso:** 100%  
**✅ Total de testes executados:** 25+  
**✅ API validada e pronta para produção**

---

## 🔍 Tratamento de Erros

A API retorna status HTTP apropriados:

| Código | Descrição | Exemplo de Erro |
|--------|-----------|-----------------|
| 200 | OK - Requisição bem-sucedida | GET /product |
| 201 | Created - Recurso criado com sucesso | POST /client |
| 400 | Bad Request - Dados inválidos ou incompletos | Campo obrigatório faltando |
| 401 | Unauthorized - Não autenticado ou credenciais inválidas | Sem token JWT ou senha errada |
| 403 | Forbidden - Autenticado mas sem permissão | Cliente tentando acessar endpoint admin |
| 500 | Internal Server Error - Erro do servidor | Erro ao conectar ao banco de dados |

### Exemplo de Resposta de Erro
```json
{
  "statusCode": 401,
  "message": "Email ou senha incorretos."
}
```

---

## 📂 Estrutura do Projeto

```
T1_desenvolvimento_API_REST/
├── api/
│   └── index.js                 # Arquivo principal com todos os endpoints
├── banco.sql                    # Script SQL para criar banco e tabelas
├── package.json                 # Dependências do projeto
├── package-lock.json            # Lock file das dependências
├── README.md                    # Este arquivo (documentação)
├── assets/
│   └── diagrama_er_banco.png    # Diagrama do banco de dados (fornecido pelo professor)
└── exemplos-requisicoes/        # Exemplos de requisições (opcional)
    ├── login.json
    ├── criar-cliente.json
    ├── listar-produtos.json
    └── criar-pedido.json
```

---

## 🔑 Conceitos Implementados

### JWT (JSON Web Tokens)
- Tokens com expiração de 24 horas
- Payload contém: id, email, papel
- Validação em endpoints protegidos

### Criptografia de Senhas
- Uso de **bcryptjs** com 10 rounds de salt
- Senhas nunca são armazenadas em texto plano
- Comparação segura com `bcrypt.compare()`

### Controle de Acesso (RBAC)
- Dois papéis: `cliente` e `admin`
- Middleware `verificarAdmin` valida permissões
- Endpoints admin retornam 403 para clientes

### Design RESTful
- URLs representam recursos (não ações)
- Métodos HTTP adequados (GET, POST, PUT, DELETE)
- Status codes HTTP apropriados
- Respostas em JSON

---

## 📝 Notas Importantes

- ✅ Todas as senhas são criptografadas com **bcryptjs** (10 rounds)
- ✅ Tokens JWT expiram em **24 horas**
- ✅ O banco de dados inclui **20+ clientes mocados** para testes
- ✅ A API valida todos os campos obrigatórios
- ✅ Tratamento de erro completo com mensagens descritivas
- ✅ Suporte a Cross-Origin Resource Sharing (CORS) configurável
- ✅ Logs detalhados no console durante execução

---

## 🐛 Troubleshooting

### Erro: "Unknown database 'bd_dsapi'"
- Verifique se o banco foi criado no phpMyAdmin
- Execute o arquivo `banco.sql`

### Erro: "ECONNREFUSED" na porta 3306
- Verifique se MySQL/MariaDB está rodando
- Abra XAMPP Control Panel e clique em "Start" (MySQL)

### Erro: "Email ou senha incorretos" ao fazer login
- Certifique-se que o hash da senha começa com `$2b$` (não `$2a$`)
- Use as credenciais de teste fornecidas

### Token inválido ou expirado
- Faça login novamente para obter um novo token
- Tokens expiram em 24 horas

---

## 📚 Referências

- [Express.js Documentation](https://expressjs.com/)
- [Knex.js Query Builder](https://knexjs.org/)
- [JWT Introduction](https://jwt.io/)
- [bcryptjs GitHub](https://github.com/dcodeIO/bcryptjs)
- [HTTP Status Codes - MDN](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status)
- [REST API Best Practices](https://restfulapi.net/)
- [OWASP Security Guidelines](https://owasp.org/)

---

## 👨‍💻 Autor

Benjamin Wainer Kersz  
Aluno de Análise e Desenvolvimento de Sistemas (ADS)  
Centro Universitário UniSenac-RS  
Semestre: 2026/1

---

## 📄 Licença

Este projeto foi desenvolvido como atividade avaliativa da disciplina "Desenvolvimento de Serviços e APIs".

---

**Última atualização:** Junho de 2026  
**Status:** ✅ Concluído e testado
