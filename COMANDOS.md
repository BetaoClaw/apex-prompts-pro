# COMANDOS RÁPIDOS - REFERÊNCIA

## DEPLOY

### Surge.sh
```bash
npm install -g surge
cd /root/.openclaw/workspace/apex/campaigns
surge
# URL: https://prompts-pro.surge.sh
```

### Servidor Local
```bash
cd /root/.openclaw/workspace/apex/campaigns
python3 -m http.server 8080
# Acesse: http://localhost:8080
```

## GIT

### Novo Repositório
```bash
cd /root/.openclaw/workspace/apex/campaigns
git init
git add .
git commit -m "Primeiro commit"
git remote add origin [URL]
git push -u origin main
```

## MONITORAMENTO

### Verificar Landings
```bash
curl -s -o /dev/null -w "%{http_code}" https://[URL]
```

### Contar Arquivos
```bash
find /root/.openclaw/workspace/apex -type f | wc -l
```

## BACKUP

### Comprimir Tudo
```bash
cd /root/.openclaw/workspace
tar -czf apex-backup-$(date +%Y%m%d).tar.gz apex/
```

### Backup para GitHub
```bash
cd /root/.openclaw/workspace/apex
git add .
git commit -m "Backup $(date)"
git push
```

---

## ESTRUTURA DE PASTAS

```
/apex/
├── assets/
│   └── products/
│       ├── prompts-interiores-v1/
│       ├── prompts-marketing-v1/
│       └── planner-notion-v1/
├── campaigns/
│   ├── landing-page-final.html
│   ├── marketing/
│   ├── planner/
│   └── bundle/
├── content/
│   ├── tiktok-scripts.md
│   ├── posts-*.md
│   ├── ads-facebook.md
│   └── emails-nutricao.md
├── platforms/
│   └── integracao-plataformas.md
├── afiliados/
│   └── programa-afiliados.md
└── [relatórios e docs]
```

---

## URLs IMPORTANTES

- Kiwify: https://kiwify.com.br
- Hotmart: https://hotmart.com
- Netlify: https://app.netlify.com/drop
- Surge: https://surge.sh
- Canva: https://canva.com
- Notion: https://notion.so

---

## CONTATOS E CREDENCIAIS

**Email principal:** julio.cp.costa@gmail.com
**Cartão:** Julio C P Costa (R$ 37 saldo)
**Senhas:** [armazenar em local seguro]

---

## COMANDOS ÚTEIS

### Limpar Terminal
```bash
clear
```

### Ver Disco
```bash
df -h
```

### Ver Processos
```bash
ps aux | grep python
```

### Matar Processo
```bash
kill -9 [PID]
```