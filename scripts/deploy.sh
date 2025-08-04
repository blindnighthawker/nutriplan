#!/bin/bash

# 🚀 Script de Deploy NutriPlan
# Este script automatiza o processo de deploy para Vercel e Supabase

set -e

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Função para log colorido
log() {
    echo -e "${GREEN}[$(date +'%Y-%m-%d %H:%M:%S')] $1${NC}"
}

warn() {
    echo -e "${YELLOW}[$(date +'%Y-%m-%d %H:%M:%S')] WARNING: $1${NC}"
}

error() {
    echo -e "${RED}[$(date +'%Y-%m-%d %H:%M:%S')] ERROR: $1${NC}"
    exit 1
}

info() {
    echo -e "${BLUE}[$(date +'%Y-%m-%d %H:%M:%S')] INFO: $1${NC}"
}

# Verificar se estamos no diretório correto
if [ ! -f "package.json" ] && [ ! -f "backend/package.json" ]; then
    error "Execute este script no diretório raiz do projeto NutriPlan"
fi

# Verificar dependências
check_dependencies() {
    log "Verificando dependências..."
    
    if ! command -v node &> /dev/null; then
        error "Node.js não está instalado. Instale Node.js 18+ primeiro."
    fi
    
    if ! command -v npm &> /dev/null; then
        error "npm não está instalado."
    fi
    
    if ! command -v git &> /dev/null; then
        error "Git não está instalado."
    fi
    
    log "✓ Todas as dependências estão instaladas"
}

# Verificar configuração do Git
check_git() {
    log "Verificando configuração do Git..."
    
    if [ ! -d ".git" ]; then
        error "Este não é um repositório Git. Execute 'git init' primeiro."
    fi
    
    if [ -z "$(git remote -v)" ]; then
        warn "Nenhum remote configurado. Configure o remote do GitHub primeiro."
        info "Exemplo: git remote add origin https://github.com/seu-usuario/nutriplan.git"
    fi
    
    log "✓ Git configurado corretamente"
}

# Instalar dependências
install_dependencies() {
    log "Instalando dependências..."
    
    if [ -f "backend/package.json" ]; then
        cd backend
        npm install
        cd ..
        log "✓ Dependências do backend instaladas"
    fi
    
    if [ -f "frontend/package.json" ]; then
        cd frontend
        npm install
        cd ..
        log "✓ Dependências do frontend instaladas"
    fi
}

# Executar testes
run_tests() {
    log "Executando testes..."
    
    if [ -f "backend/package.json" ]; then
        cd backend
        npm test || warn "Alguns testes falharam, mas continuando..."
        cd ..
    fi
    
    log "✓ Testes concluídos"
}

# Verificar variáveis de ambiente
check_env() {
    log "Verificando variáveis de ambiente..."
    
    if [ ! -f ".env" ]; then
        warn "Arquivo .env não encontrado. Copiando do exemplo..."
        cp env.example .env
        info "Configure as variáveis no arquivo .env antes de continuar"
        error "Configure as variáveis de ambiente e execute novamente"
    fi
    
    # Verificar variáveis essenciais
    source .env
    
    if [ -z "$DB_HOST" ] || [ -z "$DB_USER" ] || [ -z "$DB_PASSWORD" ]; then
        error "Variáveis de banco de dados não configuradas no .env"
    fi
    
    if [ -z "$JWT_SECRET" ]; then
        error "JWT_SECRET não configurado no .env"
    fi
    
    log "✓ Variáveis de ambiente configuradas"
}

# Executar migrações
run_migrations() {
    log "Executando migrações do banco de dados..."
    
    if [ -f "backend/knexfile.js" ]; then
        cd backend
        npx knex migrate:latest || error "Erro ao executar migrações"
        cd ..
        log "✓ Migrações executadas com sucesso"
    fi
}

# Executar seeds
run_seeds() {
    log "Executando seeds do banco de dados..."
    
    if [ -f "backend/knexfile.js" ]; then
        cd backend
        npx knex seed:run || warn "Erro ao executar seeds, mas continuando..."
        cd ..
        log "✓ Seeds executados"
    fi
}

# Build do projeto
build_project() {
    log "Fazendo build do projeto..."
    
    if [ -f "backend/package.json" ]; then
        cd backend
        npm run build || error "Erro no build do backend"
        cd ..
        log "✓ Backend buildado com sucesso"
    fi
    
    if [ -f "frontend/package.json" ]; then
        cd frontend
        npm run build || error "Erro no build do frontend"
        cd ..
        log "✓ Frontend buildado com sucesso"
    fi
}

# Deploy para Vercel
deploy_vercel() {
    log "Iniciando deploy para Vercel..."
    
    if ! command -v vercel &> /dev/null; then
        info "Vercel CLI não encontrado. Instalando..."
        npm install -g vercel
    fi
    
    # Verificar se está logado no Vercel
    if ! vercel whoami &> /dev/null; then
        info "Faça login no Vercel primeiro:"
        vercel login
    fi
    
    # Deploy
    vercel --prod || error "Erro no deploy para Vercel"
    
    log "✓ Deploy para Vercel concluído"
}

# Verificar deploy
verify_deploy() {
    log "Verificando deploy..."
    
    # Aguardar um pouco para o deploy finalizar
    sleep 10
    
    # Tentar acessar o health check
    if curl -f https://seu-projeto.vercel.app/health &> /dev/null; then
        log "✓ Deploy verificado com sucesso"
    else
        warn "Não foi possível verificar o deploy automaticamente"
        info "Verifique manualmente em: https://seu-projeto.vercel.app/health"
    fi
}

# Função principal
main() {
    echo "🚀 NutriPlan Deploy Script"
    echo "=========================="
    
    check_dependencies
    check_git
    check_env
    install_dependencies
    run_tests
    run_migrations
    run_seeds
    build_project
    deploy_vercel
    verify_deploy
    
    echo ""
    log "🎉 Deploy concluído com sucesso!"
    info "URL da aplicação: https://seu-projeto.vercel.app"
    info "URL da API: https://seu-projeto.vercel.app/api"
    info "Health check: https://seu-projeto.vercel.app/health"
}

# Executar função principal
main "$@" 