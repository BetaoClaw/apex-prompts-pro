#!/bin/bash
# Deploy script para landing page

echo "🚀 Iniciando deploy da landing page..."

# Verifica se surge está instalado
if ! command -v surge &> /dev/null; then
    echo "📦 Instalando surge..."
    npm install -g surge 2>/dev/null || yarn global add surge 2>/dev/null
fi

# Prepara diretório de deploy
mkdir -p /tmp/deploy-apex
cp /root/.openclaw/workspace/apex/campaigns/landing-page-venda.html /tmp/deploy-apex/index.html

# Deploy
cd /tmp/deploy-apex
echo "🌐 Fazendo deploy..."
surge . --domain apex-prompts-arquitetura.surge.sh --token "${SURGE_TOKEN:-}" 2>/dev/null || \
surge . --domain apex-prompts-arquitetura.surge.sh

echo "✅ Deploy completo!"
echo "🔗 URL: https://apex-prompts-arquitetura.surge.sh"