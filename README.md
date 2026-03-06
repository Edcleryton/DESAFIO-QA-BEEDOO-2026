# 🐝 DESAFIO-QA-BEEDOO-2026

> Desafio técnico para a vaga de **Analista de Qualidade de Software Júnior** — Beedoo 2026

---

## 📌 Sumário

- [Análise Inicial da Aplicação](#-análise-inicial-da-aplicação)
- [Fluxos Mapeados](#-fluxos-mapeados)
- [Pontos Críticos para Teste](#-pontos-críticos-para-teste)
- [Decisões para Criação dos Testes](#-decisões-para-criação-dos-testes)
- [Cenários e Casos de Teste](#-cenários-e-casos-de-teste)
- [Execução dos Testes — Resultados Reais](#-execução-dos-testes--resultados-reais)
- [Bugs Encontrados](#-bugs-encontrados)
- [Uso de IA](#-uso-de-ia)

---

## 🔍 Análise Inicial da Aplicação

**URL:** https://creative-sherbet-a51eac.netlify.app/

### Objetivo da Aplicação

A aplicação é um **módulo de gestão de cursos** voltado para plataformas de aprendizagem (LMS). Seu propósito é permitir que administradores **cadastrem cursos**, **visualizem o catálogo** e **excluam registros** — operações básicas de CRUD que sustentam a oferta de conteúdo educacional de uma organização.

### Funcionalidades Identificadas na Exploração

| Módulo | Funcionalidade |
|---|---|
| Listagem | Exibe os cursos cadastrados em forma de lista/cards |
| Cadastro | Formulário para criação de novo curso |
| Exclusão | Botão para remover um curso da listagem |

### Campos do Formulário de Cadastro

| Campo | Tipo | Obrigatório? (esperado) |
|---|---|---|
| Nome do Curso | Texto | Sim |
| Descrição | Texto longo | Sim |
| Data de Início | Date picker | Sim |
| Data de Fim | Date picker | Sim |
| Quantidade de Vagas | Numérico | Sim |
| Tipo de Curso | Seleção (Online/Presencial/Híbrido) | Sim |
| URL da Imagem | Texto (URL) | Não |

---

## 🔄 Fluxos Mapeados

### Fluxo 1 — Cadastro de Curso (Happy Path)
```
Acessar aplicação
  → Navegar para "Cadastrar Curso"
    → Preencher todos os campos com dados válidos
      → Clicar em "Cadastrar"
        → Curso salvo e exibido na listagem ✅
```

### Fluxo 2 — Visualização da Listagem
```
Acessar aplicação
  → Navegar para "Listar Cursos"
    → Sistema exibe cursos cadastrados ✅ (tela em branco se vazia ❌)
```

### Fluxo 3 — Exclusão de Curso
```
Acessar listagem
  → Clicar em "Excluir" em um curso
    → Confirmar exclusão
      → Mensagem de sucesso exibida, mas curso permanece na lista ❌
```

### Fluxo 4 — Cadastro com Formulário em Branco
```
Acessar formulário
  → Não preencher nenhum campo
    → Clicar em "Cadastrar"
      → Registro em branco é salvo (sem validação) ❌
```

---

## ⚠️ Pontos Críticos para Teste

Com base na exploração, os pontos de maior risco identificados foram:

1. **Validação de campos obrigatórios** — O sistema não deve aceitar o formulário vazio
2. **Exclusão de registros** — Operação crítica que deve persistir corretamente
3. **Validação de datas** — Datas incoerentes ou retroativas devem ser bloqueadas
4. **Quantidade de vagas** — Deve ser um número inteiro positivo (≥ 1)
5. **Estado vazio da listagem** — Deve exibir feedback adequado ao usuário
6. **Persistência de dados** — Ações (cadastro e exclusão) devem refletir imediatamente na UI
7. **Segurança básica** — Campos de texto devem ser protegidos contra XSS e injeções

---

## 🧠 Decisões para Criação dos Testes

### Técnicas Aplicadas

- **Partição de Equivalência** — Agrupei valores em classes válidas e inválidas para cobrir cenários sem redundância (ex: qualquer valor ≤ 0 para vagas representa a mesma classe inválida)
- **Análise de Valor Limite** — Testei fronteiras: vagas = 0, vagas = 1, datas iguais, datas invertidas
- **Teste Exploratório** — Naveguei livremente pela aplicação antes de estruturar os casos formais, o que permitiu identificar bugs não óbvios como a falha na exclusão
- **Priorização por Risco** — Concentrei mais casos nos fluxos de maior impacto no negócio (cadastro e exclusão)

### Raciocínio Durante a Análise

Ao explorar a aplicação, guiei minha análise pelas seguintes perguntas:
- *O que acontece se eu não preencher nada?* → Bug encontrado
- *O que acontece com datas inconsistentes?* → Bug encontrado
- *A exclusão realmente remove o registro?* → Bug encontrado
- *O que o usuário vê quando não há cursos?* → Bug encontrado
- *Campos numéricos aceitam valores absurdos?* → Bug encontrado

---

## 📋 Cenários e Casos de Teste

Os 29 casos de teste completos estão documentados na planilha:

🔗 **[Acessar Planilha de Casos de Teste](#)**
*(substituir pelo link do Google Sheets após upload)*

A planilha contém 3 abas:
- **Cenários de Teste** — 29 casos com ID, módulo, tipo, prioridade, passos e status real
- **Relatório de Bugs** — 6 bugs confirmados com todos os campos documentados
- **Resumo Executivo** — Métricas consolidadas da execução

---

## ▶️ Execução dos Testes — Resultados Reais

As evidências de execução estão disponíveis em:

🔗 **[Acessar Evidências no Google Drive](#)**
*(substituir pelo link da pasta compartilhada)*

### Resumo dos Resultados

| Status | Quantidade |
|---|---|
| ✅ Passou | 11 |
| ❌ Falhou | 15 |
| ⚠️ Bloqueado | 3 |
| **Total** | **29** |

> A alta taxa de falhas reflete a ausência de validações fundamentais no sistema, confirmando que o módulo necessita de revisão antes de uso em produção.

---

## 🐛 Bugs Encontrados

### BUG-001 — Tela de listagem exibida em branco sem cursos

| | |
|---|---|
| **Severidade** | Média |
| **Passos** | 1. Acessar a aplicação sem nenhum curso cadastrado; 2. Navegar para "Listar Cursos" |
| **Resultado Atual** | Tela completamente em branco — sem mensagem, sem indicação de lista vazia |
| **Resultado Esperado** | Exibir mensagem informativa: *"Nenhum curso cadastrado"* ou similar |
| **Impacto** | Usuário não consegue distinguir se a lista está vazia ou se houve erro na aplicação |

---

### BUG-002 — Sistema salva formulário completamente em branco

| | |
|---|---|
| **Severidade** | Alta |
| **Passos** | 1. Acessar o formulário de cadastro; 2. Não preencher nenhum campo; 3. Clicar em "Cadastrar" |
| **Resultado Atual** | Registro em branco é salvo e aparece na listagem |
| **Resultado Esperado** | Bloquear envio e exibir mensagem de erro em cada campo obrigatório |
| **Impacto** | Integridade dos dados comprometida; listagem poluída com registros sem valor |

---

### BUG-003 — Nenhum campo do formulário possui validação de obrigatoriedade

| | |
|---|---|
| **Severidade** | Alta |
| **Passos** | 1. Preencher apenas um campo qualquer; 2. Deixar os demais em branco; 3. Clicar em "Cadastrar" |
| **Resultado Atual** | Curso cadastrado com dados incompletos sem qualquer aviso |
| **Resultado Esperado** | Nome, Data de Início, Data de Fim e Vagas devem ser obrigatórios |
| **Impacto** | Cursos incompletos impossibilitam matrícula e comprometem o catálogo |

---

### BUG-004 — Sistema aceita data de início no passado sem alerta

| | |
|---|---|
| **Severidade** | Média |
| **Passos** | 1. Preencher Data de Início com 01/01/2020; 2. Preencher os demais campos; 3. Clicar em "Cadastrar" |
| **Resultado Atual** | Curso cadastrado com datas retroativas sem qualquer aviso |
| **Resultado Esperado** | Sistema deve exibir alerta ou impedir cadastro com Data de Início anterior à data atual |
| **Impacto** | Cursos com datas passadas confundem o catálogo e podem gerar matrículas indevidas |

---

### BUG-005 — Campo de vagas aceita valor zero

| | |
|---|---|
| **Severidade** | Alta |
| **Passos** | 1. Inserir "0" no campo Quantidade de Vagas; 2. Preencher demais campos válidos; 3. Clicar em "Cadastrar" |
| **Resultado Atual** | Curso salvo com 0 vagas, sem erro ou aviso |
| **Resultado Esperado** | Validar que vagas é um inteiro positivo (valor mínimo: 1) |
| **Impacto** | Curso aparece no catálogo mas bloqueia todas as tentativas de matrícula |

---

### BUG-006 — Exclusão de curso não persiste — curso retorna à listagem

| | |
|---|---|
| **Severidade** | Alta |
| **Passos** | 1. Acessar a listagem; 2. Clicar em "Excluir" em um curso; 3. Confirmar; 4. Verificar a listagem |
| **Resultado Atual** | Mensagem de sucesso é exibida, mas o curso continua aparecendo na listagem |
| **Resultado Esperado** | Curso deve ser removido permanentemente e desaparecer imediatamente da listagem |
| **Impacto** | Função de exclusão está inoperante — operação crítica de gestão de conteúdo não funciona |

---

## 🤖 Uso de IA

Durante este desafio, utilizei o **Claude (Anthropic)** como apoio à estruturação da documentação. As contribuições da IA foram:

- Geração do template base para o README e a planilha de testes
- Sugestão inicial de cenários de teste com base nos fluxos descritos
- Formatação e organização dos artefatos

O **raciocínio analítico foi meu**: a exploração da aplicação, a identificação dos bugs reais, a definição de severidade e impacto, e a atualização de todos os resultados com base na execução real foram realizados por mim com base na interação direta com o sistema. As sugestões da IA foram avaliadas, questionadas e adaptadas ao que foi realmente observado na aplicação.

---

## 📁 Estrutura do Repositório

```
DESAFIO-QA-BEEDOO-2026/
├── README.md                        # Documentação principal
├── casos-de-teste-beedoo-2026.xlsx  # Planilha com casos de teste e relatório de bugs
└── evidencias/                      # Prints e gravações da execução
    ├── CT-001_cadastro_sucesso.png
    ├── BUG-001_tela_branco.png
    ├── BUG-002_formulario_branco.png
    ├── BUG-004_data_passada.png
    ├── BUG-005_zero_vagas.png
    └── BUG-006_exclusao_falha.png
```

---

*Entrega: **[Seu Nome]** | Março de 2026*
