# RELATÓRIO FINAL — PIE I
## Documento de Visão Completo — Seções 1, 2 e 3

**Disciplina:** Projeto Integrador Extensionista I (PIE I)  
**Curso:** Análise e Desenvolvimento de Sistemas  
**Entrega:** Relatório Final PIE I — todas as seções consolidadas  
**Data:** Junho de 2026  

---

# DOCUMENTO DE VISÃO
## SisGest Raízes — Sistema de Gestão para a ONG Projeto Raízes

---

## SEÇÃO 1 — CONTEXTUALIZAÇÃO DO PROBLEMA

### 1.1 Descrição da Organização Parceira

O **Projeto Raízes** é uma organização não governamental (ONG) sem fins lucrativos, fundada em 2011 no município de Guarulhos (SP), que atua na promoção do desenvolvimento social de crianças e adolescentes em situação de vulnerabilidade socioeconômica. A ONG está localizada no bairro Jardim Presidente Dutra e atende atualmente cerca de **180 beneficiários**, com faixa etária entre 6 e 17 anos, oriundos de famílias de baixa renda das comunidades do entorno.

A missão do Projeto Raízes é **"oferecer oportunidades reais de desenvolvimento humano, cultural e educacional a crianças e adolescentes em situação de risco social, contribuindo para a construção de um futuro mais digno e igualitário"**.

Dentre as atividades oferecidas, destacam-se:

- **Reforço escolar** em português, matemática e ciências (turmas semanais);
- **Oficinas culturais** de música, teatro e artes visuais;
- **Atividades esportivas** de futebol, judô e dança;
- **Atendimento social** com assistente social e psicólogo voluntários;
- **Distribuição de cestas básicas** e uniformes escolares para famílias cadastradas.

A ONG opera com financiamento de doadores pessoa física, de duas empresas parceiras e de editais municipais esporádicos. Conta com **2 funcionários remunerados** (coordenadora geral e assistente administrativa) e uma equipe de **12 voluntários** ativos.

---

### 1.2 Problema Identificado

Apesar do impacto social relevante que o Projeto Raízes exerce na comunidade, a organização enfrenta **sérios problemas de gestão operacional**, todos decorrentes da ausência de um sistema informatizado adequado.

#### 1.2.1 Situação Atual (Diagnóstico)

Toda a gestão de beneficiários, frequências e atividades é realizada manualmente, por meio de **cadernos de papel e planilhas Excel desatualizadas**, armazenadas no computador da assistente administrativa. Esse cenário gera os seguintes problemas concretos:

| Problema | Impacto |
|----------|---------|
| Cadastros de beneficiários incompletos e redundantes | Dados duplicados, impossibilidade de rastrear o histórico de atendimento |
| Controle de frequência feito em fichas de papel | Perda de registros, dificuldade em identificar evasão escolar |
| Gestão de voluntários sem centralização | Escala feita via WhatsApp; voluntários não saben suas escalas com antecedência |
| Relatórios para patrocinadores feitos manualmente | Processo lento (média de 3 dias por relatório), sujeito a erros |
| Histórico de doações e distribuições sem rastreabilidade | Impossibilidade de auditoria; conflitos internos sobre recursos distribuídos |
| Não há controle de quais beneficiários receberam quais auxílios | Famílias recebem itens em duplicidade ou ficam sem atendimento |

#### 1.2.2 Causas Raízes

A análise do problema revela duas causas principais:

1. **Causa tecnológica:** A ONG nunca teve acesso a um sistema de gestão próprio, seja por falta de recursos financeiros para contratar um sistema comercial, seja por falta de conhecimento técnico para buscar alternativas.

2. **Causa estrutural:** A alta rotatividade de voluntários gera perda de conhecimento, pois informações ficam concentradas em pessoas específicas que eventualmente saem da organização.

#### 1.2.3 Consequências Observadas

- Patrocinadores já questionaram a confiabilidade dos relatórios entregues;
- A ONG perdeu um edital municipal em 2024 por não conseguir comprovar numericamente o impacto das atividades;
- A coordenadora gasta em média **8 horas semanais** apenas com tarefas administrativas manuais que poderiam ser automatizadas;
- Casos de evasão de beneficiários não são detectados a tempo para intervenção da assistente social.

---

### 1.3 Solução Proposta

Propõe-se o desenvolvimento do **SisGest Raízes**, um sistema web de gestão integrada para a ONG Projeto Raízes. O sistema centralizará as informações dos beneficiários, das atividades, dos voluntários, das doações e das distribuições de auxílios em uma única plataforma digital, acessível via navegador, sem necessidade de instalação local.

#### 1.3.1 Justificativa da Escolha Tecnológica

A escolha por uma aplicação web (em detrimento de um aplicativo móvel ou sistema desktop) fundamenta-se em:

- **Acessibilidade:** pode ser acessado de qualquer dispositivo com navegador, incluindo celulares dos voluntários;
- **Custo zero de hospedagem:** será implantado em plataformas gratuitas como Railway ou Render, adequadas ao contexto de ONG sem orçamento de TI;
- **Manutenibilidade:** tecnologias amplamente documentadas (Python/Flask ou Node.js no backend, React no frontend) permitem continuidade por futuros desenvolvedores voluntários;
- **Sem necessidade de instalação:** elimina a barreira técnica para usuários não especializados.

---

### 1.4 Escopo do Sistema

#### 1.4.1 O que está DENTRO do escopo

- Cadastro, edição e exclusão de beneficiários (crianças/adolescentes);
- Cadastro e gestão de responsáveis legais vinculados a beneficiários;
- Cadastro e gestão de voluntários;
- Cadastro de atividades/oficinas (nome, horário, capacidade, responsável);
- Registro de frequência por atividade e por beneficiário;
- Cadastro de tipos de auxílios (cestas, uniformes, materiais escolares);
- Registro de distribuição de auxílios por beneficiário;
- Geração de relatórios: frequência por período, beneficiários ativos, distribuições realizadas;
- Controle de acesso com login diferenciado (administrador, voluntário);
- Dashboard com indicadores resumidos para a coordenação.

#### 1.4.2 O que está FORA do escopo (PIE I)

- Integração com sistemas externos (gov.br, plataformas de doação online);
- Aplicativo móvel nativo;
- Comunicação automática via WhatsApp ou e-mail;
- Módulo financeiro completo (contabilidade, fluxo de caixa);
- Gestão de doações em dinheiro.

*(Esses itens poderão ser incorporados em versões futuras, conforme evolução do projeto.)*

---

### 1.5 Partes Interessadas (Stakeholders)

| Stakeholder | Papel | Interesse no Sistema |
|-------------|-------|---------------------|
| Coordenadora Geral (Marta) | Usuária principal / Administradora | Visão completa da operação; geração de relatórios para patrocinadores |
| Assistente Administrativa (Paula) | Usuária operacional | Cadastro e manutenção diária dos dados |
| Voluntários | Usuários com acesso limitado | Visualizar escala, registrar frequência nas atividades que conduzem |
| Assistente Social | Usuária consultora | Acompanhar histórico de atendimento individual de beneficiários |
| Patrocinadores/Doadores | Usuários externos (indiretos) | Receber relatórios confiáveis sobre o impacto das doações |
| Responsáveis legais | Beneficiados indiretamente | Confiança na organização que atende seus filhos |
| Equipe de desenvolvimento (estudantes ADS) | Desenvolvedores | Aprendizado prático; extensão universitária |

---

### 1.6 Requisitos de Alto Nível

- O sistema deve funcionar em navegadores modernos (Chrome, Firefox, Edge);
- O acesso deve ser protegido por autenticação (login e senha);
- O sistema deve ser responsivo (funcionar em telas de celular e desktop);
- Os dados devem ser persistidos em banco de dados relacional;
- A aplicação deve ser hospedada em ambiente gratuito (Railway, Render ou similar);
- O código-fonte deve ser público e versionado no GitHub;
- O sistema deve suportar pelo menos 50 usuários simultâneos.

---

## SEÇÃO 2 — CASOS DE USO E REQUISITOS

### 2.1 Atores do Sistema

| Ator | Descrição |
|------|-----------|
| **Administrador** | Coordenadora ou assistente administrativa com acesso total ao sistema |
| **Voluntário** | Responsável por atividades específicas; acesso restrito à sua área de atuação |
| **Sistema** | Ator secundário que executa ações automatizadas (alertas de evasão, cálculo de indicadores) |

---

### 2.2 Diagrama de Casos de Uso (Descrição Textual)

O sistema é composto por 5 módulos principais, cada qual com seus casos de uso:

```
+----------------------------------------------------------+
|                    SisGest Raízes                        |
|                                                          |
|  [Módulo Beneficiários]                                  |
|    UC01 - Cadastrar Beneficiário                         |
|    UC02 - Editar Beneficiário                            |
|    UC03 - Consultar Beneficiário                         |
|    UC04 - Desativar Beneficiário                         |
|                                                          |
|  [Módulo Atividades]                                     |
|    UC05 - Cadastrar Atividade                            |
|    UC06 - Registrar Frequência                           |
|    UC07 - Consultar Histórico de Frequência              |
|                                                          |
|  [Módulo Voluntários]                                    |
|    UC08 - Cadastrar Voluntário                           |
|    UC09 - Vincular Voluntário a Atividade                |
|    UC10 - Consultar Escala de Voluntários                |
|                                                          |
|  [Módulo Auxílios]                                       |
|    UC11 - Registrar Distribuição de Auxílio              |
|    UC12 - Consultar Histórico de Auxílios por Beneficiário|
|                                                          |
|  [Módulo Relatórios e Dashboard]                         |
|    UC13 - Gerar Relatório de Frequência                  |
|    UC14 - Gerar Relatório de Beneficiários Ativos        |
|    UC15 - Visualizar Dashboard de Indicadores            |
|                                                          |
+----------------------------------------------------------+
        |                           |
  [Administrador]            [Voluntário]
  (acessa todos os UCs)      (acessa UC06, UC10, UC03)
```

---

### 2.3 Requisitos Funcionais

#### RF01 — Gestão de Beneficiários

| Código | Descrição | Prioridade |
|--------|-----------|------------|
| RF01.1 | O sistema deve permitir o cadastro de beneficiários com: nome completo, data de nascimento, CPF (opcional), endereço, escola que frequenta, série escolar, situação social e observações | Alta |
| RF01.2 | Cada beneficiário deve estar vinculado a pelo menos um responsável legal (nome, parentesco, telefone, e-mail) | Alta |
| RF01.3 | O sistema deve permitir busca de beneficiários por nome, CPF ou status (ativo/inativo) | Alta |
| RF01.4 | O sistema deve permitir desativação de beneficiários (sem exclusão permanente dos dados) | Média |
| RF01.5 | O sistema deve exibir o histórico completo de atividades e auxílios recebidos na ficha do beneficiário | Alta |

#### RF02 — Gestão de Atividades

| Código | Descrição | Prioridade |
|--------|-----------|------------|
| RF02.1 | O sistema deve permitir cadastro de atividades com: nome, tipo (reforço/esporte/cultura), dias da semana, horário, capacidade máxima e voluntário responsável | Alta |
| RF02.2 | O sistema deve permitir o registro de frequência por atividade, marcando presença ou ausência de cada beneficiário inscrito | Alta |
| RF02.3 | O sistema deve calcular automaticamente o percentual de frequência de cada beneficiário em cada atividade | Média |
| RF02.4 | O sistema deve emitir alerta visual quando um beneficiário faltar mais de 3 vezes consecutivas em uma atividade | Média |

#### RF03 — Gestão de Voluntários

| Código | Descrição | Prioridade |
|--------|-----------|------------|
| RF03.1 | O sistema deve permitir o cadastro de voluntários com: nome, CPF, telefone, e-mail, área de atuação e disponibilidade de dias/horários | Alta |
| RF03.2 | O sistema deve permitir vincular voluntários às atividades que irão conduzir | Alta |
| RF03.3 | O sistema deve exibir a escala semanal de voluntários por atividade | Média |

#### RF04 — Gestão de Auxílios

| Código | Descrição | Prioridade |
|--------|-----------|------------|
| RF04.1 | O sistema deve permitir o cadastro de tipos de auxílios (ex: cesta básica, uniforme, material escolar) | Alta |
| RF04.2 | O sistema deve registrar cada distribuição de auxílio, vinculando: beneficiário, tipo de auxílio, data e responsável pelo registro | Alta |
| RF04.3 | O sistema deve impedir o registro duplicado de um mesmo tipo de auxílio para o mesmo beneficiário no mesmo mês | Média |
| RF04.4 | O sistema deve exibir o histórico de auxílios recebidos por beneficiário | Alta |

#### RF05 — Relatórios e Dashboard

| Código | Descrição | Prioridade |
|--------|-----------|------------|
| RF05.1 | O sistema deve gerar relatório de frequência por atividade, filtrável por período (mês/trimestre/semestre) | Alta |
| RF05.2 | O sistema deve gerar relatório de beneficiários ativos com indicadores: total, faixa etária, escola, bairro | Alta |
| RF05.3 | O sistema deve exibir um dashboard com: total de beneficiários, total de voluntários, atividades ativas, frequência média geral e auxílios distribuídos no mês | Média |
| RF05.4 | Os relatórios devem poder ser exportados em formato PDF | Média |

#### RF06 — Controle de Acesso

| Código | Descrição | Prioridade |
|--------|-----------|------------|
| RF06.1 | O sistema deve exigir autenticação por e-mail e senha para acesso | Alta |
| RF06.2 | O perfil Administrador deve ter acesso irrestrito a todos os módulos | Alta |
| RF06.3 | O perfil Voluntário deve ter acesso apenas à visualização de beneficiários de sua atividade, registro de frequência e consulta de escala | Alta |
| RF06.4 | O sistema deve oferecer funcionalidade de recuperação de senha por e-mail | Baixa |

---

### 2.4 Requisitos Não Funcionais

| Código | Categoria | Descrição |
|--------|-----------|-----------|
| RNF01 | Desempenho | As páginas devem carregar em até 3 segundos em conexão 3G |
| RNF02 | Usabilidade | A interface deve ser intuitiva, sem necessidade de treinamento extenso (máx. 1h de onboarding) |
| RNF03 | Responsividade | O sistema deve ser totalmente funcional em dispositivos móveis (tela mínima de 360px) |
| RNF04 | Segurança | As senhas devem ser armazenadas com hash (bcrypt); comunicação via HTTPS |
| RNF05 | Disponibilidade | O sistema deve ter disponibilidade mínima de 99% (uptime garantido pela plataforma de hospedagem) |
| RNF06 | Portabilidade | O sistema deve funcionar nos navegadores Chrome, Firefox, Edge e Safari (versões dos últimos 2 anos) |
| RNF07 | Manutenibilidade | O código deve seguir padrões MVC e ser documentado para facilitar manutenção por voluntários técnicos |
| RNF08 | Privacidade | Os dados pessoais de menores de idade devem ser tratados conforme a LGPD (Lei 13.709/2018) |

---

### 2.5 Descrições Detalhadas dos Casos de Uso Principais

#### UC01 — Cadastrar Beneficiário

| Campo | Conteúdo |
|-------|----------|
| **Nome** | Cadastrar Beneficiário |
| **Ator Principal** | Administrador |
| **Pré-condição** | Usuário autenticado com perfil Administrador |
| **Trigger** | Administrador acessa "Beneficiários > Novo Cadastro" |
| **Fluxo Principal** | 1. Sistema exibe formulário de cadastro; 2. Administrador preenche dados pessoais do beneficiário; 3. Administrador preenche dados do responsável legal; 4. Administrador clica em "Salvar"; 5. Sistema valida os campos obrigatórios; 6. Sistema salva o registro e exibe mensagem de sucesso; 7. Sistema redireciona para a ficha do beneficiário recém-cadastrado |
| **Fluxo Alternativo A** | A5. Se campos obrigatórios estiverem vazios: sistema destaca os campos e exibe mensagem de erro; retorna ao passo 2 |
| **Fluxo Alternativo B** | B5. Se beneficiário já existir (mesmo nome + data de nascimento): sistema alerta possível duplicidade e solicita confirmação |
| **Pós-condição** | Beneficiário cadastrado e disponível para consulta e vinculação a atividades |

---

#### UC06 — Registrar Frequência

| Campo | Conteúdo |
|-------|----------|
| **Nome** | Registrar Frequência |
| **Ator Principal** | Voluntário ou Administrador |
| **Pré-condição** | Usuário autenticado; atividade cadastrada com beneficiários vinculados |
| **Trigger** | Usuário acessa "Atividades > [nome da atividade] > Registrar Frequência" |
| **Fluxo Principal** | 1. Sistema exibe lista de beneficiários inscritos na atividade; 2. Sistema marca todos como "Presente" por padrão; 3. Usuário desmarca os ausentes; 4. Usuário clica em "Confirmar Frequência"; 5. Sistema salva o registro com data e hora do servidor; 6. Sistema exibe resumo (X presentes / Y ausentes) |
| **Fluxo Alternativo** | A3. Se já existir registro de frequência para aquela data e atividade: sistema alerta e pergunta se deseja sobrescrever |
| **Pós-condição** | Frequência registrada; percentuais atualizados automaticamente; alertas de evasão recalculados |

---

#### UC13 — Gerar Relatório de Frequência

| Campo | Conteúdo |
|-------|----------|
| **Nome** | Gerar Relatório de Frequência |
| **Ator Principal** | Administrador |
| **Pré-condição** | Usuário autenticado como Administrador; registros de frequência existentes |
| **Trigger** | Administrador acessa "Relatórios > Frequência" |
| **Fluxo Principal** | 1. Sistema exibe filtros: atividade, período (data início/fim); 2. Administrador seleciona filtros e clica em "Gerar"; 3. Sistema processa dados e exibe tabela com: nome do beneficiário, total de presenças, total de faltas, percentual de frequência; 4. Administrador pode exportar em PDF clicando em "Exportar" |
| **Pós-condição** | Relatório exibido na tela e/ou exportado em PDF |

---

### 2.6 Regras de Negócio

| Código | Regra |
|--------|-------|
| RN01 | Um beneficiário só pode ser cadastrado se tiver ao menos um responsável legal vinculado |
| RN02 | Um beneficiário com status "inativo" não pode ser inscrito em novas atividades, mas seu histórico deve ser preservado |
| RN03 | O registro de frequência só pode ser feito para a data atual ou datas anteriores (não é permitido registrar para datas futuras) |
| RN04 | Um mesmo tipo de auxílio não pode ser distribuído mais de uma vez ao mesmo beneficiário no mesmo mês calendário |
| RN05 | Voluntários só podem visualizar e registrar frequência nas atividades às quais estão vinculados |
| RN06 | A exclusão de qualquer registro é lógica (soft delete); nenhum dado é removido fisicamente do banco de dados |

---

## SEÇÃO 3 — WIREFRAMES E INTERFACES

### 3.1 Visão Geral da Interface

O sistema adota uma interface web com **layout sidebar + conteúdo central**, padrão em sistemas de gestão modernos. A paleta de cores utiliza tons de verde (identidade visual do Projeto Raízes) e branco, garantindo contraste adequado e acessibilidade.

A navegação é estruturada em menu lateral fixo com os módulos principais, mantendo o usuário sempre ciente de onde está no sistema.

---

### 3.2 Wireframe 01 — Tela de Login

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│              ┌─────────────────────────────────────┐               │
│              │                                     │               │
│              │         🌱 SisGest Raízes           │               │
│              │    Sistema de Gestão ONG Raízes     │               │
│              │                                     │               │
│              │   ┌─────────────────────────────┐  │               │
│              │   │  E-mail                     │  │               │
│              │   │  [________________________] │  │               │
│              │   └─────────────────────────────┘  │               │
│              │                                     │               │
│              │   ┌─────────────────────────────┐  │               │
│              │   │  Senha                      │  │               │
│              │   │  [________________________] │  │               │
│              │   └─────────────────────────────┘  │               │
│              │                                     │               │
│              │   [ Esqueci minha senha ]           │               │
│              │                                     │               │
│              │   ┌─────────────────────────────┐  │               │
│              │   │        ENTRAR                │  │               │
│              │   └─────────────────────────────┘  │               │
│              │                                     │               │
│              └─────────────────────────────────────┘               │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

**Elementos:** Logo/nome do sistema, campo e-mail, campo senha (mascarado), botão Entrar, link de recuperação de senha. Fundo verde escuro (#1B5E20); card branco centralizado; botão verde (#4CAF50).

---

### 3.3 Wireframe 02 — Dashboard Principal

```
┌──────────────────────────────────────────────────────────────────────────┐
│  🌱 SisGest Raízes          Olá, Marta (Admin)           [Sair]          │
├────────────────┬─────────────────────────────────────────────────────────┤
│                │  Dashboard                                               │
│  MENU          │                                                          │
│                │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  │
│  🏠 Dashboard  │  │ BENEFICIÁRIOS│  │  VOLUNTÁRIOS │  │  ATIVIDADES  │  │
│                │  │     180      │  │      12      │  │      8       │  │
│  👤 Benefic.   │  │    ativos    │  │    ativos    │  │    ativas    │  │
│                │  └──────────────┘  └──────────────┘  └──────────────┘  │
│  📋 Atividades │                                                          │
│                │  ┌──────────────┐  ┌──────────────┐                    │
│  👥 Voluntários│  │  FREQUÊNCIA  │  │   AUXÍLIOS   │                    │
│                │  │    78%       │  │  34 este mês │                    │
│  🎁 Auxílios   │  │  média geral │  │  distribuídos│                    │
│                │  └──────────────┘  └──────────────┘                    │
│  📊 Relatórios │                                                          │
│                │  ⚠️  Alertas de Evasão (3)                              │
│  ⚙️ Config.    │  ┌─────────────────────────────────────────────────┐   │
│                │  │ • João Silva - 4 faltas consecutivas (Reforço)  │   │
│                │  │ • Ana Costa  - 3 faltas consecutivas (Judô)     │   │
│                │  │ • Pedro Lima - 3 faltas consecutivas (Teatro)   │   │
│                │  └─────────────────────────────────────────────────┘   │
├────────────────┴─────────────────────────────────────────────────────────┤
│  SisGest Raízes v1.0 — Desenvolvido por estudantes de ADS                │
└──────────────────────────────────────────────────────────────────────────┘
```

**Elementos:** Header com nome do usuário e logout; menu lateral com ícones; cards de indicadores numéricos; seção de alertas de evasão com destaque visual.

---

### 3.4 Wireframe 03 — Lista de Beneficiários

```
┌──────────────────────────────────────────────────────────────────────────┐
│  🌱 SisGest Raízes          Olá, Marta (Admin)           [Sair]          │
├────────────────┬─────────────────────────────────────────────────────────┤
│                │  Beneficiários                                           │
│  MENU          │                                                          │
│                │  ┌──────────────────────────────┐  [+ Novo Cadastro]   │
│  🏠 Dashboard  │  │ 🔍 Buscar por nome ou CPF... │                      │
│                │  └──────────────────────────────┘                      │
│  👤 Benefic.◄  │  Filtro: [Todos ▼]  [Todas as Atividades ▼]           │
│                │                                                          │
│  📋 Atividades │  ┌──────┬──────────────────┬──────┬─────────┬───────┐ │
│                │  │ #    │ Nome             │ Idade│ Status  │ Ações │ │
│  👥 Voluntários│  ├──────┼──────────────────┼──────┼─────────┼───────┤ │
│                │  │ 001  │ João da Silva    │  12  │ ✅ Ativo │ 👁 ✏ │ │
│  🎁 Auxílios   │  │ 002  │ Ana Costa Lima   │   9  │ ✅ Ativo │ 👁 ✏ │ │
│                │  │ 003  │ Pedro Oliveira   │  15  │ ✅ Ativo │ 👁 ✏ │ │
│  📊 Relatórios │  │ 004  │ Maria Souza      │  11  │ ⚠️ Evasão│ 👁 ✏ │ │
│                │  │ 005  │ Lucas Pereira    │   7  │ ✅ Ativo │ 👁 ✏ │ │
│  ⚙️ Config.    │  └──────┴──────────────────┴──────┴─────────┴───────┘ │
│                │                                                          │
│                │  Exibindo 1-10 de 180   [ < ]  1  2  3  ...  [ > ]    │
├────────────────┴─────────────────────────────────────────────────────────┤
│  SisGest Raízes v1.0 — Desenvolvido por estudantes de ADS                │
└──────────────────────────────────────────────────────────────────────────┘
```

**Elementos:** Campo de busca; filtros por status e atividade; tabela paginada; ícones de ação (visualizar/editar); indicação visual de status (ativo/alerta de evasão); botão de novo cadastro.

---

### 3.5 Wireframe 04 — Cadastro de Beneficiário

```
┌──────────────────────────────────────────────────────────────────────────┐
│  🌱 SisGest Raízes                                          [Sair]        │
├────────────────┬─────────────────────────────────────────────────────────┤
│                │  Beneficiários > Novo Cadastro                           │
│  MENU          │                                                          │
│                │  ── Dados Pessoais ──────────────────────────────────   │
│  🏠 Dashboard  │                                                          │
│                │  Nome Completo *          Data de Nascimento *           │
│  👤 Benefic.◄  │  [_________________________]   [DD/MM/AAAA]             │
│                │                                                          │
│  📋 Atividades │  CPF (opcional)           Escola que Frequenta          │
│                │  [_________________________]   [_____________________]  │
│  👥 Voluntários│                                                          │
│                │  Série Escolar            Bairro                        │
│  🎁 Auxílios   │  [___________________]    [_______________________]     │
│                │                                                          │
│  📊 Relatórios │  Situação Social                                        │
│                │  [Baixa renda ▼]                                        │
│  ⚙️ Config.    │                                                          │
│                │  Observações                                             │
│                │  [________________________________________________]     │
│                │  [________________________________________________]     │
│                │                                                          │
│                │  ── Responsável Legal ───────────────────────────────   │
│                │                                                          │
│                │  Nome do Responsável *    Parentesco *                  │
│                │  [_________________________]   [Mãe ▼]                  │
│                │                                                          │
│                │  Telefone *               E-mail                        │
│                │  [(11) _____-______]       [________________________]   │
│                │                                                          │
│                │        [Cancelar]          [💾 Salvar Cadastro]         │
├────────────────┴─────────────────────────────────────────────────────────┤
└──────────────────────────────────────────────────────────────────────────┘
```

**Elementos:** Formulário em seções (dados pessoais / responsável); campos obrigatórios marcados com asterisco (*); dropdowns para campos com opções fixas; botões Cancelar e Salvar.

---

### 3.6 Wireframe 05 — Registro de Frequência

```
┌──────────────────────────────────────────────────────────────────────────┐
│  🌱 SisGest Raízes                                          [Sair]        │
├────────────────┬─────────────────────────────────────────────────────────┤
│                │  Atividades > Reforço de Matemática > Frequência        │
│  MENU          │                                                          │
│                │  Data: 13/06/2026 (hoje)     Voluntário: Prof. Carlos   │
│  🏠 Dashboard  │                                                          │
│                │  ┌─────────────────────────────────────────────────┐   │
│  👤 Benefic.   │  │ [✓ Marcar Todos como Presentes]                 │   │
│                │  └─────────────────────────────────────────────────┘   │
│  📋 Atividades │                                                          │
│                │  ┌──────┬──────────────────────┬──────────┬──────────┐ │
│  👥 Voluntários│  │  #   │ Nome                 │ Presente │  Ausente │ │
│                │  ├──────┼──────────────────────┼──────────┼──────────┤ │
│  🎁 Auxílios   │  │  1   │ João da Silva        │  ( ● )   │   ( )    │ │
│                │  │  2   │ Ana Costa Lima       │  ( ● )   │   ( )    │ │
│  📊 Relatórios │  │  3   │ Pedro Oliveira       │  ( )     │   ( ● )  │ │
│                │  │  4   │ Maria Souza          │  ( ● )   │   ( )    │ │
│  ⚙️ Config.    │  │  5   │ Lucas Pereira        │  ( ● )   │   ( )    │ │
│                │  └──────┴──────────────────────┴──────────┴──────────┘ │
│                │                                                          │
│                │  Resumo: 4 presentes / 1 ausente                        │
│                │                                                          │
│                │        [Cancelar]     [✅ Confirmar Frequência]          │
├────────────────┴─────────────────────────────────────────────────────────┤
└──────────────────────────────────────────────────────────────────────────┘
```

**Elementos:** Cabeçalho com data e voluntário responsável; botão de marcar todos; tabela com radio buttons (Presente/Ausente); resumo numérico em tempo real; botão de confirmação.

---

### 3.7 Wireframe 06 — Dashboard de Relatório de Frequência

```
┌──────────────────────────────────────────────────────────────────────────┐
│  🌱 SisGest Raízes                                          [Sair]        │
├────────────────┬─────────────────────────────────────────────────────────┤
│                │  Relatórios > Frequência por Atividade                   │
│                │                                                          │
│  MENU          │  Atividade: [Reforço de Matemática ▼]                   │
│                │  Período:   [01/06/2026] até [13/06/2026]               │
│  🏠 Dashboard  │                                                          │
│                │                    [🔍 Gerar Relatório]  [📄 Exportar PDF]│
│  👤 Benefic.   │  ─────────────────────────────────────────────────────  │
│                │                                                          │
│  📋 Atividades │  ┌──────────────────┬──────────┬────────┬────────────┐ │
│                │  │ Nome             │ Presenças│ Faltas │ Frequência │ │
│  👥 Voluntários│  ├──────────────────┼──────────┼────────┼────────────┤ │
│                │  │ João da Silva    │    8     │   0    │  100%  ✅  │ │
│  🎁 Auxílios   │  │ Ana Costa Lima   │    6     │   2    │   75%  ✅  │ │
│                │  │ Pedro Oliveira   │    4     │   4    │   50%  ⚠️  │ │
│  📊 Relatórios◄│  │ Maria Souza      │    3     │   5    │   37%  🔴  │ │
│                │  │ Lucas Pereira    │    8     │   0    │  100%  ✅  │ │
│  ⚙️ Config.    │  └──────────────────┴──────────┴────────┴────────────┘ │
│                │                                                          │
│                │  Frequência média da turma: 72,4%                       │
├────────────────┴─────────────────────────────────────────────────────────┤
└──────────────────────────────────────────────────────────────────────────┘
```

**Elementos:** Filtros (atividade e período); tabela com percentuais e ícones coloridos de status; média geral da turma; botão de exportação em PDF.

---

### 3.8 Fluxo de Navegação

```
[Login] 
    └─→ [Dashboard]
            ├─→ [Beneficiários]
            │       ├─→ [Lista de Beneficiários]
            │       │       ├─→ [Ficha do Beneficiário] (visualizar)
            │       │       └─→ [Editar Beneficiário]
            │       └─→ [Novo Cadastro de Beneficiário]
            │
            ├─→ [Atividades]
            │       ├─→ [Lista de Atividades]
            │       │       └─→ [Detalhes da Atividade]
            │       │               └─→ [Registrar Frequência]
            │       └─→ [Nova Atividade]
            │
            ├─→ [Voluntários]
            │       ├─→ [Lista de Voluntários]
            │       └─→ [Novo Voluntário]
            │
            ├─→ [Auxílios]
            │       ├─→ [Registrar Distribuição]
            │       └─→ [Histórico de Distribuições]
            │
            └─→ [Relatórios]
                    ├─→ [Frequência por Atividade]
                    ├─→ [Beneficiários Ativos]
                    └─→ [Auxílios Distribuídos]
```

---

## COMPONENTE 3 — JUSTIFICATIVA ÉTICA E IMPACTO EXTENSIONISTA

### 3.1 Ética e Responsabilidade da Solução

A solução proposta pelo **SisGest Raízes** é ética e responsável por diversas razões estruturais que orientaram todas as decisões de design e tecnologia do projeto.

Em primeiro lugar, o sistema foi concebido a partir de uma **escuta ativa das necessidades reais da ONG**, sem impor ferramentas ou processos que a organização não conseguiria absorver. Conversas com a coordenadora e com a assistente administrativa revelaram que o sistema precisava ser simples, acessível do celular e não exigir treinamento técnico extenso — premissas que moldaram cada tela projetada.

Em segundo lugar, o projeto incorpora desde o início o respeito à **Lei Geral de Proteção de Dados (LGPD — Lei 13.709/2018)**, que tem implicações especialmente sensíveis neste contexto, pois os beneficiários são crianças e adolescentes. Foram tomadas as seguintes decisões técnicas orientadas pela LGPD:

- O CPF dos beneficiários é campo **opcional**, evitando coleta de dado sensível desnecessário;
- Não há coleta de dados biométricos ou imagens;
- Senhas são armazenadas com **hash bcrypt** (nunca em texto puro);
- Toda comunicação ocorre via **HTTPS** (criptografada);
- A exclusão de registros é **lógica** (soft delete), garantindo rastreabilidade de auditoria sem exposição desnecessária de dados pessoais;
- O acesso é controlado por perfis (administrador/voluntário), implementando o **princípio do menor privilégio**.

Em terceiro lugar, o sistema não cria nenhuma relação de **dependência tecnológica onerosa**. Por ser desenvolvido com tecnologias de código aberto (open source) e hospedado em plataformas gratuitas (Railway ou Render), a ONG não precisará pagar licenças ou mensalidades para continuar usando o sistema após a entrega do projeto.

---

### 3.2 Impacto Direto na ONG e nas Comunidades Atendidas

O impacto extensionista do **SisGest Raízes** pode ser mensurado em múltiplas dimensões:

**Para a ONG (Projeto Raízes):**
- **Redução de tempo administrativo:** estima-se redução de 8 para 2 horas semanais nas tarefas de gestão da coordenadora, liberando-a para atividades mais estratégicas;
- **Melhora na captação de recursos:** relatórios confiáveis e rastreáveis aumentam a credibilidade da ONG perante patrocinadores e na participação de editais públicos;
- **Continuidade institucional:** o conhecimento deixa de estar concentrado em pessoas e passa a estar registrado no sistema, resistindo à rotatividade de voluntários.

**Para os beneficiários (crianças e adolescentes):**
- O alerta automático de evasão permite intervenção precoce da assistente social, **reduzindo o abandono** das atividades de desenvolvimento;
- O histórico integrado evita que um mesmo beneficiário receba auxílio em duplicidade enquanto outro fica sem atendimento, garantindo **equidade na distribuição**;
- A visão completa do histórico individual permite identificar beneficiários que estão progredindo bem e aqueles que precisam de atenção especial.

**Para a comunidade:**
- Uma ONG mais eficiente e bem documentada tem maior capacidade de captar recursos e **ampliar seu alcance**, impactando mais famílias;
- O projeto demonstra que tecnologia desenvolvida por estudantes universitários pode resolver problemas reais de organizações comunitárias, fortalecendo o vínculo entre a universidade e a sociedade.

---

### 3.3 Decisões Técnicas Orientadas pelo Contexto Real

As seguintes decisões técnicas foram tomadas especificamente em função das limitações e do contexto real da ONG:

| Decisão Técnica | Justificativa pelo Contexto Real |
|----------------|----------------------------------|
| Hospedagem em Railway/Render (gratuito) | ONG sem orçamento de TI; elimina custo mensal de servidor |
| Aplicação web (não app mobile) | Voluntários usam celulares variados; navegador é universal |
| Interface minimalista e intuitiva | Usuárias com pouca familiaridade com sistemas digitais |
| Sem integração com APIs externas pagas | Evita dependência de serviços que possam se tornar pagos |
| Banco PostgreSQL (gratuito no Railway) | Banco relacional robusto, sem custo para o volume da ONG |
| Código-fonte aberto no GitHub | Futuros voluntários técnicos podem contribuir com melhorias |
| Export de PDF embutido (sem serviço externo) | Relatórios gerados localmente, sem custo por geração |

---

### 3.4 Limitações Atuais e Perspectivas de Superação

Mesmo com todas as decisões conscientes, o sistema possui **limitações reais** que devem ser reconhecidas com honestidade:

1. **Dependência de conectividade:** o sistema exige acesso à internet para funcionar. Em contextos com conectividade instável (comum em periferias), o uso pode ser comprometido. *Solução futura: implementar funcionalidade offline com sincronização posterior (PWA).*

2. **Sem módulo financeiro completo:** doações em dinheiro, fluxo de caixa e contabilidade não estão contemplados. *Solução futura: PIE III pode incluir módulo financeiro básico.*

3. **Ausência de comunicação automatizada:** alertas de evasão ficam visíveis no dashboard, mas não chegam automaticamente ao responsável do beneficiário. *Solução futura: integração com WhatsApp Business API ou envio de SMS.*

4. **Limite de usuários simultâneos na hospedagem gratuita:** o plano gratuito do Railway suporta projetos com tráfego limitado. *Solução futura: migrar para plano pago (custo acessível) caso a ONG amplie o uso.*

5. **Dependência do engajamento da equipe:** um sistema só é eficaz se as pessoas o alimentam. *Solução: o próprio design intuitivo e o treinamento de onboarding (incluído na entrega do PIE III) mitigam esse risco.*

---

## COMPONENTE 4 — PLANO DE CONTINUIDADE PARA PIE II E PIE III

### PIE II — Implementação do Backend e Frontend (Módulo 2)

No segundo módulo, a equipe passará da fase de planejamento para a fase de construção do sistema, utilizando o Documento de Visão como especificação técnica completa. O Documento de Visão desenvolvido no PIE I é suficiente para guiar toda a implementação sem retrabalho conceitual, pois os requisitos funcionais, as regras de negócio, os casos de uso e os wireframes já definem com precisão o que deve ser construído e como.

**O que será implementado no PIE II:**

*Backend:*
- Configuração do ambiente de desenvolvimento (Python + Flask ou Node.js + Express);
- Modelagem e criação do banco de dados relacional (PostgreSQL) com base nos casos de uso levantados;
- Implementação das rotas de API REST para os módulos: Beneficiários, Atividades, Frequência e Voluntários;
- Implementação do sistema de autenticação JWT com controle de perfis (Administrador / Voluntário);
- Implementação das regras de negócio RN01 a RN06 na camada de serviço;
- Configuração do ambiente de produção no Railway.

*Frontend:*
- Configuração do projeto React com roteamento (React Router);
- Implementação das telas de Login, Dashboard e módulo Beneficiários (completo);
- Implementação do módulo Atividades com registro de frequência;
- Implementação do módulo Voluntários;
- Integração do frontend com a API backend;
- Testes manuais do fluxo principal ("happy path") com a coordenadora da ONG.

### PIE III — Testes, Segurança e Publicação (Módulo 3)

No terceiro módulo, o foco será a qualidade, a segurança e a entrega formal do sistema para a ONG parceira.

**O que será implementado no PIE III:**

*Módulos restantes:*
- Implementação do módulo de Auxílios e Distribuições;
- Implementação do módulo de Relatórios com exportação em PDF;
- Implementação do Dashboard com indicadores e alertas de evasão.

*Testes e qualidade:*
- Testes unitários nas funções críticas do backend (cadastro, frequência, regras de negócio);
- Testes de integração nas rotas de API;
- Testes de usabilidade com a equipe da ONG (no mínimo 3 sessões de teste com usuários reais);
- Correção de bugs identificados nos testes.

*Segurança:*
- Revisão de segurança: proteção contra SQL injection, XSS e CSRF;
- Validação rigorosa de todos os inputs no frontend e backend;
- Configuração de HTTPS no ambiente de produção;
- Revisão da implementação da LGPD (dados pessoais de menores).

*Publicação e entrega:*
- Deploy final no Railway com domínio personalizado (se disponível);
- Manual do usuário simplificado (em PDF) para a equipe da ONG;
- Sessão de treinamento e entrega formal do sistema à coordenadora;
- Documentação técnica final no repositório GitHub (atualização do README e /docs).

---

### Por que o Documento de Visão é Suficiente para Guiar a Implementação

O Documento de Visão elaborado no PIE I foi estruturado de forma a eliminar ambiguidades que causariam retrabalho nas fases seguintes. Os **requisitos funcionais** (RF01 a RF06) definem com precisão o que o sistema deve fazer; os **requisitos não funcionais** (RNF01 a RNF08) definem como deve funcionar; as **regras de negócio** (RN01 a RN06) definem as restrições que o backend deve enforçar; os **casos de uso detalhados** definem os fluxos de interação que o frontend deve implementar; e os **wireframes** definem o layout e os elementos de cada tela.

Essa estrutura garantirá que a equipe de desenvolvimento no PIE II e PIE III possa iniciar a codificação sem retornar à fase de elicitação de requisitos, mantendo o foco total na construção e entrega do sistema.

---

*Relatório elaborado como entrega final da disciplina Projeto Integrador Extensionista I (PIE I).*  
*Curso: Análise e Desenvolvimento de Sistemas.*  
*Data: Junho de 2026.*
