#!/bin/bash
# ============================================================
# SCRIPT DE UPLOAD — DESAFIO-QA-BEEDOO-2026
# Execute este arquivo na pasta onde estão o README.md
# e o casos-de-teste-beedoo-2026.xlsx
# ============================================================

set -e

REPO_URL="https://github.com/Edcleryton/DESAFIO-QA-BEEDOO-2026.git"
REPO_DIR="DESAFIO-QA-BEEDOO-2026"

echo ""
echo "🐝 Upload — DESAFIO-QA-BEEDOO-2026"
echo "====================================="

# 1. Verifica se os arquivos existem na pasta atual
for f in "README.md" "casos-de-teste-beedoo-2026.xlsx"; do
  if [ ! -f "$f" ]; then
    echo "❌ Arquivo não encontrado: $f"
    echo "   Coloque este script na mesma pasta que os arquivos e tente novamente."
    exit 1
  fi
done
echo "✅ Arquivos encontrados"

# 2. Clona o repositório
echo ""
echo "📥 Clonando repositório..."
git clone "$REPO_URL" "$REPO_DIR"
cd "$REPO_DIR"

# 3. Configura identidade git (se necessário)
git config user.email "edcleryton.gabriel@gmail.com"
git config user.name "Edcleryton"

# 4. Copia os arquivos para dentro do repositório
echo "📂 Copiando arquivos..."
cp "../README.md" .
cp "../casos-de-teste-beedoo-2026.xlsx" .

# 5. Cria pasta de evidências com um README placeholder
mkdir -p evidencias
cat > evidencias/README.md << 'EOF'
# Evidências de Execução dos Testes

Esta pasta contém prints e gravações da execução dos casos de teste.

## Arquivos esperados

| Arquivo | Descrição |
|---|---|
| CT-001_cadastro_sucesso.png | Curso cadastrado com sucesso e aparecendo na listagem |
| BUG-001_tela_branco.png | Tela de listagem em branco sem cursos |
| BUG-002_formulario_branco.png | Formulário em branco sendo salvo |
| BUG-004_data_passada.png | Cadastro aceito com data retroativa |
| BUG-005_zero_vagas.png | Curso salvo com 0 vagas |
| BUG-006_exclusao_falha.png | Mensagem de exclusão, mas curso permanece na lista |

> Evidências adicionais disponíveis no Google Drive: [link]
EOF

echo "✅ Pasta 'evidencias/' criada com README"

# 6. Adiciona tudo e faz commit
echo ""
echo "📝 Fazendo commit..."
git add .
git commit -m "feat: adiciona documentação completa do desafio QA Beedoo 2026

- README com análise da aplicação, fluxos e bugs documentados
- Planilha com 29 casos de teste (casos positivos, negativos, segurança)
- Relatório de 6 bugs confirmados durante execução real
- Pasta de evidências criada"

# 7. Push
echo ""
echo "🚀 Enviando para o GitHub..."
git push origin main

echo ""
echo "✅ Tudo enviado com sucesso!"
echo "🔗 Acesse: https://github.com/Edcleryton/DESAFIO-QA-BEEDOO-2026"
