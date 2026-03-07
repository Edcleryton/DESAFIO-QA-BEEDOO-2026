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
| Listagem | Exibe os cursos cadastrados em cards |
| Cadastro | Formulário para criação de novo curso |
| Exclusão | Botão para remover um curso da listagem |

### Campos do Formulário de Cadastro

| Campo | Tipo | Obrigatório? (esperado) | Observação |
|---|---|---|---|
| Nome do Curso | Texto | Sim | — |
| Descrição | Texto longo | Sim | — |
| Instrutor | Texto | Sim | — |
| URL da Imagem de Capa | Texto (URL) | Não | Não renderiza imagem no card |
| Data de Início | Date picker | Sim | Aceita datas passadas e ano 275760 |
| Data de Fim | Date picker | Sim | Sem validação de consistência |
| Número de Vagas | Numérico | Sim | Aceita 0, negativos e valores absurdos |
| Tipo de Curso | Seleção | Sim | Altera campos extras dinamicamente |
| Link de Inscrição | Texto (URL) | Não | Aparece apenas quando tipo = Online; não exibido no card |
| Endereço | Texto | Não | Aparece apenas quando tipo = Presencial; não exibido no card |

---

## 🔄 Fluxos Mapeados

### Fluxo 1 — Cadastro de Curso (Happy Path)
```
Acessar aplicação
  → Navegar para "Cadastrar Curso"
    → Preencher todos os campos com dados válidos
      → Clicar em "Cadastrar Curso"
        → Curso salvo e exibido na listagem ✅
        → Imagem NÃO renderizada no card ❌
        → Endereço/Link NÃO exibidos no card ❌
```

### Fluxo 2 — Visualização da Listagem
```
Acessar aplicação
  → Navegar para "Listar Cursos"
    → Sistema exibe cursos cadastrados ✅
    → Tela em branco se não há cursos (sem mensagem) ❌
    → Cards sem tamanho uniforme ❌
    → Cards não são clicáveis para ver detalhes ❌
```

### Fluxo 3 — Exclusão de Curso
```
Acessar listagem
  → Clicar em "Excluir Curso"
    → Mensagem "Curso excluído com sucesso!" exibida
      → Curso continua na listagem ❌
      → API retorna 405 Method Not Allowed ❌
```

### Fluxo 4 — Cadastro com Formulário em Branco
```
Acessar formulário
  → Não preencher nenhum campo
    → Clicar em "Cadastrar Curso"
      → Registro em branco salvo sem validação ❌
```

### Fluxo 5 — Reload da Página de Cadastro
```
Acessar /new-course
  → Pressionar F5
    → Erro 404 Page not found ❌
```

---

## ⚠️ Pontos Críticos para Teste

1. **Validação de campos obrigatórios** — Nenhum campo possui validação
2. **Exclusão de registros** — API com método DELETE não configurado (405)
3. **Validação de datas** — Aceita datas passadas e anos absurdos (50000)
4. **Quantidade de vagas** — Aceita zero, negativos e números com 70+ dígitos
5. **Estado vazio da listagem** — Tela em branco sem feedback ao usuário
6. **Rota /new-course** — Quebra com 404 ao recarregar a página
7. **Campos dinâmicos** — Link de inscrição / Endereço sem validação e não exibidos no card
8. **Imagem de capa** — URL aceita mas imagem não renderiza no card
9. **Detalhes do curso** — Card não é clicável; informações ficam inacessíveis
10. **Layout da listagem** — Cards com tamanhos inconsistentes e sobreposição

---

## 🧠 Decisões para Criação dos Testes

### Técnicas Aplicadas

- **Partição de Equivalência** — Agrupei valores em classes válidas e inválidas para cobertura sem redundância
- **Análise de Valor Limite** — Testei fronteiras: vagas = 0, vagas = 1, datas extremas (passado, ano 275760)
- **Teste Exploratório** — Naveguei livremente pela aplicação, revelando bugs como 404 no reload, campos dinâmicos, falha de DELETE na API e imagem não renderizada
- **Teste de Segurança** — Testei XSS via `<script>alert('XSS')</script>` — React sanitizou corretamente ✅
- **Análise de Rede (DevTools)** — Inspecionei requisições HTTP para identificar a causa raiz do bug de exclusão (405)
- **Priorização por Risco** — Concentrei casos nos fluxos de maior impacto no negócio

### Raciocínio Durante a Análise

- *O que acontece se eu não preencher nada?* → BUG-002 e BUG-003
- *A exclusão realmente remove o registro?* → BUG-006 e BUG-008
- *O que o usuário vê sem cursos?* → BUG-001
- *O que acontece com datas extremas?* → BUG-004 e BUG-009
- *E se recarregar a página?* → BUG-007
- *O sistema é vulnerável a XSS?* → Não — React escapa HTML ✅
- *O que acontece com valores absurdos em vagas?* → BUG-010
- *A imagem cadastrada aparece no card?* → BUG-014
- *Consigo ver todas as informações do curso na listagem?* → BUG-015

---

## 📋 Cenários e Casos de Teste

🔗 **[Acessar Planilha de Casos de Teste](https://docs.google.com/spreadsheets/d/1bPn9Sr3JQMKtlPz3PTYfKFEU5VpqxEC_/edit?usp=sharing)**

A planilha contém 3 abas:
- **Cenários de Teste** — 30 casos com ID, módulo, tipo, prioridade, passos e status real
- **Relatório de Bugs** — 17 bugs documentados com todos os campos
- **Resumo Executivo** — Métricas consolidadas da execução

---

## ▶️ Execução dos Testes — Resultados Reais

🔗 **[Acessar Evidências no Google Drive](https://drive.google.com/drive/folders/1tglB2AyVbu3IYV5hz929GWy6wH8zYFvC?usp=sharing)**

### Resumo dos Resultados

| Status | Quantidade |
|---|---|
| ✅ Passou | 9 |
| ❌ Falhou | 21 |
| ⚠️ Bloqueado | 0 |
| **Total** | **30** |

---

## 🐛 Bugs Encontrados

### BUG-001 — Tela de listagem exibida em branco sem cursos

| | |
|---|---|
| **Severidade** | Média |
| **Passos** | 1. Acessar sem cursos cadastrados; 2. Navegar para "Listar Cursos" |
| **Resultado Atual** | Tela completamente em branco — sem mensagem, sem feedback |
| **Resultado Esperado** | Exibir mensagem: *"Nenhum curso cadastrado"* |
| **Impacto** | Usuário não distingue lista vazia de erro na aplicação |

---

### BUG-002 — Sistema salva formulário completamente em branco

| | |
|---|---|
| **Severidade** | Alta |
| **Passos** | 1. Não preencher nenhum campo; 2. Clicar em "Cadastrar Curso" |
| **Resultado Atual** | Registro em branco salvo e exibido na listagem |
| **Resultado Esperado** | Bloquear envio e exibir mensagens de erro nos campos obrigatórios |
| **Impacto** | Integridade dos dados comprometida |

---

### BUG-003 — Nenhum campo possui validação de obrigatoriedade

| | |
|---|---|
| **Severidade** | Alta |
| **Passos** | 1. Preencher apenas um campo; 2. Deixar demais em branco; 3. Cadastrar |
| **Resultado Atual** | Curso cadastrado com dados incompletos sem aviso |
| **Resultado Esperado** | Nome, Datas, Vagas e Tipo devem ser obrigatórios |
| **Impacto** | Cursos incompletos impossibilitam matrícula |

---

### BUG-004 — Sistema aceita data de início no passado

| | |
|---|---|
| **Severidade** | Média |
| **Passos** | 1. Inserir Data de Início: 01/01/1993; 2. Cadastrar |
| **Resultado Atual** | Curso cadastrado com data retroativa sem aviso |
| **Resultado Esperado** | Alertar ou bloquear datas anteriores à data atual |
| **Impacto** | Cursos com datas passadas confundem o catálogo |

---

### BUG-005 — Campo de vagas aceita valor zero

| | |
|---|---|
| **Severidade** | Alta |
| **Passos** | 1. Inserir 0 em Número de Vagas; 2. Cadastrar |
| **Resultado Atual** | Curso salvo com 0 vagas sem erro |
| **Resultado Esperado** | Validar que vagas ≥ 1 |
| **Impacto** | Curso no catálogo sem possibilidade de matrícula |

---

### BUG-006 — Exclusão não persiste — curso continua na listagem

| | |
|---|---|
| **Severidade** | Alta |
| **Passos** | 1. Clicar em "Excluir Curso"; 2. Confirmar; 3. Verificar listagem |
| **Resultado Atual** | Mensagem de sucesso exibida, mas curso permanece |
| **Resultado Esperado** | Curso removido permanentemente |
| **Impacto** | Função de exclusão completamente inoperante |

---

### BUG-007 — Erro 404 ao recarregar a página de cadastro

| | |
|---|---|
| **Severidade** | Alta |
| **Passos** | 1. Acessar `/new-course`; 2. Pressionar F5 |
| **Resultado Atual** | Tela preta com "Page not found" do Netlify |
| **Resultado Esperado** | Página recarrega normalmente |
| **Impacto** | Fluxo principal quebra com ação comum do usuário |

---

### BUG-008 — API retorna 405 Method Not Allowed na exclusão

| | |
|---|---|
| **Severidade** | Alta |
| **Passos** | 1. Clicar em "Excluir Curso"; 2. Inspecionar DevTools > Network |
| **Resultado Atual** | `DELETE /test-api/courses/1` → **405 Method Not Allowed** |
| **Resultado Esperado** | API aceita DELETE e remove o registro |
| **Impacto** | Causa raiz do BUG-006 — falha de configuração no backend |

---

### BUG-009 — Campo de data aceita anos absurdos (ex: ano 275760)

| | |
|---|---|
| **Severidade** | Média |
| **Passos** | 1. Inserir Data de Início: 01/05/275760; 2. Cadastrar |
| **Resultado Atual** | Curso cadastrado com data no ano 275760 |
| **Resultado Esperado** | Limitar datas a um intervalo razoável |
| **Impacto** | Dados sem sentido de negócio poluem o catálogo |

---

### BUG-010 — Campo de vagas aceita números com dezenas de dígitos

| | |
|---|---|
| **Severidade** | Média |
| **Passos** | 1. Inserir número com 70+ dígitos em Vagas; 2. Cadastrar |
| **Resultado Atual** | Valor absurdo salvo, quebrando o layout do card |
| **Resultado Esperado** | Limitar campo a valor máximo razoável (ex: 99999) |
| **Impacto** | Layout da listagem quebra |

---

### BUG-011 — Cards da listagem com tamanhos inconsistentes e sobreposição

| | |
|---|---|
| **Severidade** | Baixa |
| **Passos** | 1. Cadastrar cursos com conteúdos variados; 2. Visualizar listagem |
| **Resultado Atual** | Cards com alturas variadas, sobreposição entre cards adjacentes |
| **Resultado Esperado** | Cards com tamanho uniforme sem sobreposição |
| **Impacto** | Experiência visual degradada; conteúdo ilegível em alguns casos |

---

### BUG-012 — Campos dinâmicos por tipo de curso sem validação

| | |
|---|---|
| **Severidade** | Média |
| **Passos** | 1. Selecionar "Presencial" → aparece "Endereço"; 2. Selecionar "Online" → aparece "Link de Inscrição" |
| **Resultado Atual** | Campos extras sem validação de formato ou obrigatoriedade |
| **Resultado Esperado** | Campos dinâmicos validados conforme tipo selecionado |
| **Impacto** | Usuário envia cadastro com endereço ou link inválidos |

---

### BUG-013 — XSS via `<script>` não executa — React sanitiza ✅

| | |
|---|---|
| **Severidade** | Baixa (mitigado) |
| **Passos** | 1. Inserir `<script>alert('XSS')</script>` em todos os campos; 2. Cadastrar; 3. Verificar listagem |
| **Resultado Atual** | Texto exibido literalmente como string — script **não executa** |
| **Resultado Esperado** | Comportamento correto — React escapa HTML por padrão |
| **Impacto** | Risco residual baixo. Recomenda-se testar `<img src=x onerror=alert(1)>` |

---

### BUG-014 — URL da imagem de capa não é renderizada no card

| | |
|---|---|
| **Severidade** | Média |
| **Passos** | 1. Inserir URL direta de imagem válida: https://pixabay.com/pt/images/download/studio_lichtfang-winter-10129189_1920.jpg; 2. Cadastrar; 3. Verificar o card na listagem |
| **Resultado Atual** | Área de imagem exibe espaço em branco — imagem não renderiza mesmo com URL válida e acessível (status 200) |
| **Resultado Esperado** | Imagem de capa exibida no card da listagem |
| **Impacto** | Catálogo visualmente incompleto; imagens essenciais para identificação dos cursos |

---

### BUG-016 — Campo de vagas aceita valores negativos

| | |
|---|---|
| **Severidade** | Alta |
| **Passos** | 1. Inserir -10 no campo Número de Vagas; 2. Preencher demais campos válidos; 3. Clicar em "Cadastrar Curso" |
| **Resultado Atual** | Curso cadastrado com número negativo de vagas sem erro ou aviso |
| **Resultado Esperado** | Sistema deve validar que vagas é um inteiro positivo (≥ 1) e bloquear valores negativos |
| **Impacto** | Curso no catálogo com vagas negativas pode causar erros em cálculos de disponibilidade e matrículas |

---

### BUG-015 — Card não é clicável — informações completas inacessíveis

| | |
|---|---|
| **Severidade** | Alta |
| **Passos** | 1. Cadastrar curso com Endereço ou Link de Inscrição; 2. Acessar listagem; 3. Tentar clicar no card |
| **Resultado Atual** | Card não responde ao clique — Endereço e Link de Inscrição nunca são exibidos |
| **Resultado Esperado** | Cards clicáveis abrindo tela de detalhes com todas as informações |
| **Impacto** | Usuário não acessa informações críticas como local do curso e como se inscrever |

---

### BUG-017 — Aplicação possui 52 violações de acessibilidade WCAG 2.1 AA

| | |
|---|---|
| **Severidade** | Alta |
| **Ferramenta** | TestMu AI — Full Page Scan (WCAG 2.1 AA) |
| **Resultado Atual** | 52 problemas: 30 Serious e 22 Moderate — contraste insuficiente, imagens sem alt text, zoom desabilitado, sem H1, título não descritivo, idioma não configurado |
| **Resultado Esperado** | Aplicação em conformidade com WCAG 2.1 AA |
| **Impacto** | Inacessível para usuários com deficiência; risco legal pela Lei Brasileira de Inclusão (LBI) |

---

## 🤖 Uso de IA

Durante este desafio, utilizei o **Claude (Anthropic)** como apoio à estruturação da documentação:
- Geração de templates para README e planilha de testes
- Sugestão inicial de cenários de teste
- Formatação e organização dos artefatos

O **raciocínio analítico, exploração real da aplicação, identificação dos bugs, análise via DevTools e definição de severidades** foram realizados por mim com base na interação direta com o sistema.

---

## 📁 Estrutura do Repositório

```
DESAFIO-QA-BEEDOO-2026/
├── README.md
├── casos-de-teste-beedoo-2026.xlsx
└── evidencias/
    ├── BUG-001_tela_branco.png
    ├── BUG-002_formulario_branco.png
    ├── BUG-004_data_passada_1993.png
    ├── BUG-005_zero_vagas.png
    ├── BUG-006_exclusao_curso_continua_1.png
    ├── BUG-006_exclusao_curso_continua_2.png
    ├── BUG-007_404_reload_pagina_cadastro.png
    ├── BUG-008_405_method_not_allowed_devtools.png
    ├── BUG-009_data_ano_50000.png
    ├── BUG-010_vagas_numero_absurdo.png
    ├── BUG-011_cards_tamanho_inconsistente.png
    ├── BUG-012_campos_dinamicos.png
    ├── BUG-013_xss_nao_executa.png
    ├── BUG-014_imagem_nao_renderiza.png
    ├── BUG-015_card_nao_clicavel.png
    ├── BUG-016_vagas_negativo.png
    └── BUG-017_acessibilidade_wcag_report.pdf
```

---

*Entrega: **[Seu Nome]** | Março de 2026*
