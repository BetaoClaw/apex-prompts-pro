#!/bin/bash
# Script de deploy rápido para APEX Prompts
# Execute: ./deploy-instantaneo.sh

echo "🚀 DEPLOY DA LANDING PAGE"
echo "========================"
echo ""

# Verifica surge
if ! command -v surge &> /dev/null; then
    echo "📦 Instalando surge..."
    npm install -g surge
fi

# Prepara diretório
mkdir -p /tmp/apex-landing
cp landing-page-venda.html /tmp/apex-landing/index.html
cd /tmp/apex-landing

# Pergunta dados
echo ""
echo "🔧 Configuração:"
read -p "Digite seu email: " email
read -s -p "Crie uma senha: " password
echo ""
read -p "Nome do domínio (ex: meus-prompts.surge.sh): " domain

# Login e deploy
echo "$email" | surge --project . --domain $domain

echo ""
echo "✅ DEPLOY CONCLUÍDO!"
echo "🔗 Sua landing page está em: https://$domain"
echo ""
echo "📋 Próximos passos:"
echo "1. Configure o link de pagamento (Mercado Pago/PayPal)"
echo "2. Copie os posts de /apex/campaigns/posts-brasil.md"
echo "3. Cole nas redes sociais"
echo "4. Acompanhe as vendas!"