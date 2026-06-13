# SisGest Raízes
### Sistema de Gestão para a ONG Projeto Raízes

Sistema web de gestão integrada desenvolvido como projeto extensionista universitário (PIE I — Análise e Desenvolvimento de Sistemas), em parceria com a ONG **Projeto Raízes**, organização sem fins lucrativos localizada em Guarulhos (SP) que atende crianças e adolescentes em situação de vulnerabilidade socioeconômica.

---

## Sobre a ONG Projeto Raízes

O **Projeto Raízes** atua desde 2011 no bairro Jardim Presidente Dutra, Guarulhos (SP), oferecendo reforço escolar, oficinas culturais, atividades esportivas e assistência social para aproximadamente 180 crianças e adolescentes de famílias de baixa renda.

**Problema resolvido:** A ONG gerenciava todos os seus dados (beneficiários, frequências, voluntários, distribuição de auxílios) em planilhas Excel e cadernos de papel, causando perda de informações, dificuldade na prestação de contas a patrocinadores e impossibilidade de detectar evasão de beneficiários.

---

## Funcionalidades do Sistema

- Cadastro e gestão de beneficiários e responsáveis legais
- Cadastro e gestão de voluntários e atividades
- Registro de frequência por atividade
- Alerta automático de evasão (3+ faltas consecutivas)
- Controle de distribuição de auxílios (cestas básicas, uniformes etc.)
- Relatórios exportáveis em PDF
- Dashboard com indicadores de impacto
- Controle de acesso por perfis (Administrador / Voluntário)

---

## Tecnologias Utilizadas

| Camada | Tecnologia |
|--------|-----------|
| Frontend | React.js + CSS Modules |
| Backend | Node.js + Express (ou Python + Flask) |
| Banco de Dados | PostgreSQL |
| Autenticação | JWT (JSON Web Tokens) |
| Hospedagem | Railway (gratuito) |
| Versionamento | Git + GitHub |

---

## Estrutura de Pastas

```
sisgest-raizes/
├── /docs           → Documentação do projeto (Documento de Visão, diagramas)
├── /backend        → API REST (Node.js/Express ou Python/Flask)
├── /frontend       → Interface web (React.js)
├── /database       → Scripts SQL de criação e seed do banco de dados
├── .env.example    → Variáveis de ambiente necessárias (sem valores reais)
├── .gitignore      → Arquivos ignorados pelo Git
└── README.md       → Este arquivo
```

---

## Pré-requisitos

- Node.js v18+ (ou Python 3.11+)
- PostgreSQL 15+
- Git
- Conta no Railway (para deploy gratuito)

---

## Instruções de Instalação

### 1. Clonar o repositório

```bash
git clone https://github.com/seu-usuario/sisgest-raizes.git
cd sisgest-raizes
```

### 2. Configurar variáveis de ambiente

```bash
cp .env.example .env
# Edite o arquivo .env com suas configurações locais
```

### 3. Configurar o banco de dados

```bash
cd database
psql -U postgres -f schema.sql
psql -U postgres -f seed.sql   # dados de exemplo (opcional)
```

### 4. Iniciar o Backend

```bash
cd backend
npm install          # ou: pip install -r requirements.txt
npm run dev          # ou: flask run
```

> O backend estará disponível em: `http://localhost:3001`

### 5. Iniciar o Frontend

```bash
cd frontend
npm install
npm start
```

> O frontend estará disponível em: `http://localhost:3000`

---

## Acesso ao Sistema (Demo)

Após a instalação, acesse `http://localhost:3000` e utilize as credenciais de demonstração:

| Perfil | E-mail | Senha |
|--------|--------|-------|
| Administrador | admin@projetoraizes.org | admin123 |
| Voluntário | voluntario@projetoraizes.org | vol123 |

> **Atenção:** Altere as senhas padrão antes de colocar em produção.

---

## Documentação

O Documento de Visão completo (Seções 1, 2 e 3) está disponível em [`/docs/Documento_de_Visao_PIE_I.pdf`](docs/Documento_de_Visao_PIE_I.pdf).

---

## Conformidade com a LGPD

Este sistema lida com dados pessoais de crianças e adolescentes e foi desenvolvido respeitando os princípios da **Lei Geral de Proteção de Dados (LGPD — Lei 13.709/2018)**:

- Coleta mínima de dados (CPF opcional)
- Senhas armazenadas com hash bcrypt
- Comunicação via HTTPS
- Exclusão lógica (soft delete) para rastreabilidade
- Controle de acesso por perfil (princípio do menor privilégio)

---

## Status do Projeto

| Fase | Status |
|------|--------|
| PIE I — Documento de Visão | ✅ Concluído |
| PIE II — Backend + Frontend | 🔄 Em andamento |
| PIE III — Testes + Publicação | ⏳ Planejado |

---

## Licença

Este projeto é de código aberto, desenvolvido para fins extensionistas e sociais. Distribuído sob a licença MIT.

---

*Desenvolvido por estudantes do curso de Análise e Desenvolvimento de Sistemas — PIE I, 2026.*
