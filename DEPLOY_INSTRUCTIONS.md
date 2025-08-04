# 🚀 Instruções Completas de Deploy - NutriPlan

## 📋 Resumo do que foi criado

✅ **Estrutura completa do projeto NutriPlan**
✅ **Configuração para Vercel e Supabase**
✅ **Scripts de deploy automatizados**
✅ **Migrações do banco de dados**
✅ **GitHub Actions para CI/CD**

## 🎯 Próximos Passos para Deploy

### 1. 📦 Preparar o Repositório GitHub

```bash
# No diretório do projeto
git init
git add .
git commit -m "Initial commit: NutriPlan platform"

# Criar repositório no GitHub e conectar
git remote add origin https://github.com/SEU_USUARIO/nutriplan.git
git branch -M main
git push -u origin main
```

### 2. 🗄️ Configurar Supabase

1. **Criar projeto no Supabase:**
   - Acesse [supabase.com](https://supabase.com)
   - Clique em "New Project"
   - Nome: `nutriplan-db`
   - Escolha região próxima
   - Anote a senha do banco!

2. **Executar migrações:**
   - Vá em **SQL Editor** no Supabase
   - Execute o conteúdo do arquivo: `supabase/migrations/20240101000000_initial_schema.sql`

3. **Obter credenciais:**
   - Vá em **Settings** > **Database**
   - Copie: Host, Database, Port, User, Password

### 3. ⚙️ Configurar Vercel

1. **Conectar com GitHub:**
   - Acesse [vercel.com](https://vercel.com)
   - Faça login com GitHub
   - Clique em "New Project"
   - Importe o repositório `nutriplan`

2. **Configurar variáveis de ambiente:**
   - Vá em **Settings** > **Environment Variables**
   - Adicione todas as variáveis do arquivo `env.example`

3. **Configurar build:**
   - Framework Preset: Node.js
   - Build Command: `cd backend && npm install`
   - Output Directory: `backend`
   - Install Command: `npm install`

### 4. 🔧 Configurar GitHub Secrets (Opcional)

Para deploy automático, adicione no GitHub > Settings > Secrets:

```bash
VERCEL_TOKEN=sua_token_vercel
ORG_ID=seu_org_id_vercel
PROJECT_ID=seu_project_id_vercel
DATABASE_URL=sua_url_supabase
DB_HOST=db.supabase.co
DB_PORT=5432
DB_NAME=postgres
DB_USER=postgres
DB_PASSWORD=sua_senha_supabase
```

### 5. 🚀 Fazer Deploy

**Opção A - Script Automatizado:**
```bash
./scripts/deploy.sh
```

**Opção B - Deploy Manual:**
```bash
# Instalar Vercel CLI
npm i -g vercel

# Login no Vercel
vercel login

# Deploy
vercel --prod
```

## ✅ Verificação do Deploy

Após o deploy, teste:

```bash
# Health check
curl https://SEU_PROJETO.vercel.app/health

# API base
curl https://SEU_PROJETO.vercel.app/api

# Verificar logs
vercel logs
```

## 🎉 Funcionalidades Implementadas

### ✅ Backend Completo
- **Autenticação JWT**
- **CRUD de usuários**
- **Sistema de pontos e recompensas**
- **Planos de refeição personalizados**
- **Listas de compras inteligentes**
- **Comunidade e fórum**
- **Avaliações de receitas**

### ✅ Banco de Dados
- **28+ tabelas otimizadas**
- **Índices para performance**
- **Triggers automáticos**
- **Relacionamentos completos**

### ✅ Deploy Automatizado
- **GitHub Actions**
- **Scripts de deploy**
- **Configuração Vercel/Supabase**
- **Monitoramento e logs**

## 🔧 Troubleshooting

### Erro de Conexão com Banco
```bash
# Verificar variáveis no Vercel
vercel env ls

# Testar conexão local
psql "postgresql://postgres:SENHA@db.supabase.co:5432/postgres"
```

### Erro de Build
```bash
# Verificar dependências
cd backend && npm install

# Verificar Node.js version
node --version  # Deve ser 18+
```

### Erro de CORS
- Configure `FRONTEND_URL` no Vercel
- Verifique configurações de CORS no código

## 📊 Monitoramento

### Vercel Dashboard
- **Functions**: Monitorar performance
- **Analytics**: Métricas de uso
- **Logs**: Debug de erros

### Supabase Dashboard
- **Database**: Queries e performance
- **Logs**: Atividade do banco
- **Usage**: Uso de recursos

## 🔐 Segurança

### Variáveis Sensíveis
- ✅ Nunca commite `.env`
- ✅ Use variáveis do Vercel
- ✅ Rotacione JWT regularmente

### Rate Limiting
- ✅ Configurado no código
- ✅ Monitoramento de ataques

## 📈 Próximos Passos

1. **Configurar domínio customizado**
2. **Implementar testes automatizados**
3. **Configurar backup automático**
4. **Implementar monitoramento avançado**
5. **Configurar CDN para assets**

## 📞 Suporte

- **Documentação**: [docs/](docs/)
- **Issues**: GitHub Issues
- **Deploy Guide**: [deploy-setup.md](deploy-setup.md)
- **Quick Deploy**: [QUICK_DEPLOY.md](QUICK_DEPLOY.md)

---

## 🎯 Checklist Final

- [ ] Repositório criado no GitHub
- [ ] Projeto criado no Supabase
- [ ] Migrações executadas
- [ ] Projeto criado no Vercel
- [ ] Variáveis de ambiente configuradas
- [ ] Deploy realizado
- [ ] Health check funcionando
- [ ] API respondendo

**🎉 Parabéns! Seu NutriPlan está pronto para revolucionar a gastronomia!**

---

**NutriPlan** - Transformando a experiência culinária através da inteligência artificial 🚀 