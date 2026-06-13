# Frontend — SisGest Raízes

> Esta pasta conterá a interface web do sistema em React.js, implementada no PIE II.

## Estrutura prevista (PIE II)

```
frontend/
├── public/
│   └── index.html
├── src/
│   ├── components/     → Componentes reutilizáveis (Button, Table, Card, etc.)
│   ├── pages/          → Telas do sistema (Login, Dashboard, Beneficiarios, etc.)
│   ├── services/       → Chamadas à API (axios)
│   ├── context/        → Contexto de autenticação (AuthContext)
│   ├── hooks/          → Custom hooks
│   └── App.jsx         → Roteamento principal
├── package.json
└── .env.example
```

## Telas previstas

- `/login` — Tela de autenticação
- `/dashboard` — Painel principal com indicadores
- `/beneficiarios` — Lista e cadastro de beneficiários
- `/atividades` — Lista de atividades e registro de frequência
- `/voluntarios` — Lista e cadastro de voluntários
- `/auxilios` — Registro e histórico de distribuições
- `/relatorios` — Geração e exportação de relatórios

*Implementação completa no PIE II.*
