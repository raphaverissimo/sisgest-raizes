# Backend — SisGest Raízes

> Esta pasta conterá a API REST do sistema, implementada no PIE II.

## Estrutura prevista (PIE II)

```
backend/
├── src/
│   ├── controllers/    → Handlers das rotas (beneficiarios, atividades, etc.)
│   ├── models/         → Modelos do banco de dados
│   ├── routes/         → Definição das rotas da API
│   ├── middleware/     → Autenticação JWT, validação
│   ├── services/       → Regras de negócio
│   └── database/       → Configuração da conexão com PostgreSQL
├── .env.example        → (ver raiz do projeto)
├── package.json        → Dependências Node.js
└── server.js           → Ponto de entrada da aplicação
```

## Endpoints previstos

| Método | Rota | Descrição |
|--------|------|-----------|
| POST | /auth/login | Autenticação do usuário |
| GET | /beneficiarios | Listar beneficiários |
| POST | /beneficiarios | Cadastrar beneficiário |
| PUT | /beneficiarios/:id | Editar beneficiário |
| GET | /atividades | Listar atividades |
| POST | /atividades/:id/frequencia | Registrar frequência |
| GET | /relatorios/frequencia | Relatório de frequência |

*Implementação completa no PIE II.*
