# 🚀 Deploy Rápido - NutriPlan

## ⚡ Deploy em 5 Passos

### 1. 📦 Preparar Repositório

```bash
# Clone ou crie o repositório
git init
git add .
git commit -m "Initial commit: NutriPlan platform"

# Conectar com GitHub
git remote add origin https://github.com/SEU_USUARIO/nutriplan.git
git branch -M main
git push -u origin main
```

### 2. 🗄️ Configurar Supabase

1. Acesse [supabase.com](https://supabase.com)
2. Crie novo projeto: `nutriplan-db`
3. Anote a senha do banco
4. Vá em **Settings** > **Database** e copie as credenciais

### 3. ⚙️ Configurar Vercel

1. Acesse [vercel.com](https://vercel.com)
2. Importe o repositório do GitHub
3. Configure as variáveis de ambiente:

```bash
# Supabase
DB_HOST=db.supabase.co
DB_PORT=5432
DB_NAME=postgres
DB_USER=postgres
DB_PASSWORD=SUA_SENHA_SUPABASE
DATABASE_URL=postgresql://postgres:SUA_SENHA_SUPABASE@db.supabase.co:5432/postgres

# JWT
JWT_SECRET=SEU_JWT_SECRET_MUITO_SEGURO
JWT_EXPIRES_IN=7d

# Supabase Keys
SUPABASE_URL=SUA_URL_SUPABASE
SUPABASE_ANON_KEY=SUA_CHAVE_ANONIMA
SUPABASE_SERVICE_ROLE_KEY=SUA_CHAVE_SERVICE_ROLE

# App
NODE_ENV=production
FRONTEND_URL=https://SEU_PROJETO.vercel.app
```

### 4. 🗃️ Executar Migrações

No Supabase Dashboard > SQL Editor, execute:

```sql
-- Criar tabelas (copie o conteúdo das migrações)
-- 001_create_users_table
-- 002_create_user_profiles_table
-- 003_create_user_preferences_table
-- etc...
```

### 5. 🚀 Deploy Automático

```bash
# Usar o script de deploy
./scripts/deploy.sh

# Ou deploy manual
vercel --prod
```

## ✅ Verificação

Após o deploy, teste:

```bash
# Health check
curl https://SEU_PROJETO.vercel.app/health

# API
curl https://SEU_PROJETO.vercel.app/api
```

## 🔧 Troubleshooting Rápido

### Erro de Conexão com Banco
- Verifique as variáveis de ambiente no Vercel
- Confirme se o Supabase está ativo

### Erro de Build
- Verifique se todas as dependências estão no package.json
- Confirme Node.js version 18+

### Erro de CORS
- Configure FRONTEND_URL corretamente
- Verifique configurações de CORS no código

## 📞 Suporte

- **Documentação**: [docs/](docs/)
- **Issues**: GitHub Issues
- **Deploy Guide**: [deploy-setup.md](deploy-setup.md)

---

**🎉 Seu NutriPlan está no ar!** 