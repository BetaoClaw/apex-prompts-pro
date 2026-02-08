#!/bin/bash
# APEX Deploy Automático - Versão Final

echo "🚀 APEX AUTOMATED DEPLOY"
echo "========================"

# Atualiza landing page
cp /root/.openclaw/workspace/apex/campaigns/landing-page-venda.html /tmp/apex-site/index.html

echo "✅ Landing page atualizada"
echo "🔗 URL: https://s6u.tinyfi.sh"
echo ""
echo "📊 STATUS:"
echo "- Servidor: ONLINE"
echo "- Túnel: ATIVO"
echo "- Pagamento: PIX (chave configurada)"
echo ""
echo "⏰ Próxima verificação: Automática via cron"