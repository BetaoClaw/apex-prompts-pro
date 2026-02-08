# DEPLOY GITHUB PAGES — PASSO A PASSO

## 1. CRIAR REPOSITÓRIO NO GITHUB

### Acesse: github.com/new

**Preencha:**
- Repository name: `prompts-pro-arquitetura`
- Description: `Landing page - Prompts Pro Arquitetura de Interiores`
- Public: ✅
- Add README: ❌
- Add .gitignore: ❌
- Choose license: ❌

Clique: **Create repository**

---

## 2. PREPARAR ARQUIVOS LOCALMENTE

```bash
# Criar pasta do projeto
mkdir prompts-pro-arquitetura
cd prompts-pro-arquitetura

# Copiar landing page
cp /root/.openclaw/workspace/apex/campaigns/landing-page-final.html index.html

# Inicializar git
git init
git add index.html
git commit -m "Landing page v1.0"
```

---

## 3. CONECTAR AO GITHUB

No GitHub, copie o comando em "…or push an existing repository":

```bash
git remote add origin https://github.com/SEU_USUARIO/prompts-pro-arquitetura.git
git branch -M main
git push -u origin main
```

---

## 4. ATIVAR GITHUB PAGES

No repositório GitHub:
1. Vá em **Settings** (aba superior)
2. No menu lateral, clique em **Pages**
3. Em "Source", selecione: **Deploy from a branch**
4. Branch: **main**, Folder: **/(root)**
5. Clique **Save**

---

## 5. SUA URL

Aguarde 2-3 minutos.

**URL será:**
`https://SEU_USUARIO.github.io/prompts-pro-arquitetura`

---

## 6. CONFIGURAR CHECKOUT (KIWIFY)

### Acesse: kiwify.com.br

1. Crie conta gratuita
2. Dashboard → "Novo Produto"
3. Preencha:
   - Nome: "Prompts Pro: Arquitetura de Interiores"
   - Preço: R$ 47,00
   - Tipo: Digital
4. Em "Página de Vendas", ative "Usar URL externa"
5. Cole sua URL do GitHub Pages
6. Em "Checkout", configure:
   - Pix ✅
   - Cartão ✅
   - Boleto ✅
7. Em "Entrega", faça upload do arquivo `prompts.json`
8. Configure e-mail automático com o link de download

---

## 7. LINK FINAL DE VENDAS

O link para divulgar será:
`https://pay.kiwify.com.br/XXXXX`

(Substitua XXXXX pelo ID gerado pela Kiwify)

---

## CHECKLIST

- [ ] Criar repositório GitHub
- [ ] Fazer upload do index.html
- [ ] Ativar GitHub Pages
- [ ] Criar conta Kiwify
- [ ] Configurar produto (R$ 47)
- [ ] Conectar landing page ao checkout
- [ ] Testar compra
- [ ] Postar nas redes sociais

---

**TEMPO ESTIMADO:** 15 minutos