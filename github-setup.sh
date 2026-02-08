#!/bin/bash
# CRIAR REPOSITÓRIO GITHUB E COMPARTILHAR TUDO

echo "🚀 Criando repositório GitHub para compartilhamento..."

# Configurar git
git config --global user.email "julin50cents@gmail.com"
git config --global user.name "Prompts Pro"

# Inicializar repositório
cd /root/.openclaw/workspace/apex
git init

# Adicionar todos os arquivos
git add .

# Commit inicial
git commit -m "Initial commit: Produtos, landings e conteúdo completo"

echo "✅ Repositório local criado!"
echo ""
echo "📋 PRÓXIMOS PASSOS MANUAIS:"
echo "1. Acesse https://github.com/new"
echo "2. Nome: prompts-pro-arquitetura"
echo "3. Descrição: Landing page e conteúdo - Prompts Pro Arquitetura"
echo "4. Público: Sim"
echo "5. Clique 'Create repository'"
echo "6. Copie os comandos de push"
echo "7. Cole aqui e eu executo"
echo ""
echo "📁 Arquivos prontos para upload:"
ls -la