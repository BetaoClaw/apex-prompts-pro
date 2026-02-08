#!/bin/bash
# DEPLOY RÁPIDO - SURGE.SH

echo "🚀 Iniciando deploy automático..."

# Verificar se surge está instalado
if ! command -v surge &> /dev/null; then
    echo "📦 Instalando surge..."
    npm install -g surge
fi

# Ir para pasta das landings
cd /root/.openclaw/workspace/apex/campaigns

# Deploy
echo "🌐 Fazendo deploy..."
surge --domain prompts-pro-arquitetura.surge.sh --project . 

echo "✅ Deploy concluído!"
echo "URL: https://prompts-pro-arquitetura.surge.sh"