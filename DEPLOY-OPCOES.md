# OPÇÕES DE DEPLOY RÁPIDO (SEM AUTENTICAÇÃO)

## OPÇÃO 1: Netlify Drop (MAIS FÁCIL)
1. Acesse: https://app.netlify.com/drop
2. Arraste a pasta com os arquivos HTML
3. Pronto! URL gerada automaticamente
4. Gratuito, HTTPS, CDN global

## OPÇÃO 2: Surge.sh (CLI)
```bash
npm install -g surge
surge /root/.openclaw/workspace/apex/campaigns
```
URL: prompts-pro-arquitetura.surge.sh

## OPÇÃO 3: Tiiny.site
1. Acesse: https://tiiny.site
2. Faça upload do arquivo ZIP
3. URL curta gerada

## OPÇÃO 4: GitHub Pages (com token)
Se tiver GITHUB_TOKEN:
```bash
curl -X POST https://api.github.com/user/repos \
  -H "Authorization: token GITHUB_TOKEN" \
  -d '{"name":"prompts-pro","private":false}'
```

## ARQUIVOS PRONTOS PARA UPLOAD
- /apex/campaigns/landing-page-final.html (Arquitetura)
- /apex/campaigns/marketing/index.html (Marketing)
- /apex/campaigns/landing-pages.zip (pacote completo)

## CHECKOUT RECOMENDADO
Kiwify: https://kiwify.com.br
- Taxa: 4,99%
- Pix instantâneo
- Entrega automática