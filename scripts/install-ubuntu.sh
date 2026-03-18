#!/bin/bash
#
# SYNOPSIS
#     Instala Node.js, Gemini CLI, Taskmaster AI, .NET 9 SDK, Reqnroll e Expressium em Ubuntu
# DESCRIPTION
#     Script de instalacao automatizada com confirmacao do usuario antes de cada instalacao
#

set -e

PROJECT_PATH="${1:-.}"

# Cores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

ERROR_COUNT=0

step() {
    echo -e "\n${CYAN}==> $1${NC}"
}

found() {
    echo -e "${GREEN}[OK] $1${NC}"
}

not_found() {
    echo -e "${YELLOW}[NAO ENCONTRADO] $1${NC}"
}

error_msg() {
    echo -e "${RED}[ERRO] $1${NC}"
    ((ERROR_COUNT++))
}

ask_confirm() {
    local message="$1"
    echo -n "$message (s/n): "
    read -r response
    [[ "$response" =~ ^[sS]$ ]]
}

command_exists() {
    command -v "$1" &> /dev/null
}

# ============================================
# VERIFICACOES E INSTALACOES
# ============================================

# --- Node.js ---
step "Verificando Node.js..."
if command_exists node; then
    found "Node.js $(node --version) encontrado"
else
    not_found "Node.js nao instalado"
    echo "   Necessario para: Gemini CLI, Taskmaster AI e ferramentas de desenvolvimento"
    echo "   Install: curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash - && sudo apt-get install -y nodejs"
    echo ""
    if ask_confirm "Instalar Node.js LTS?"; then
        curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
        sudo apt-get install -y nodejs
        found "Node.js instalado"
    else
        echo -e "[SKIP] Node.js nao sera instalado"
    fi
fi

# --- Gemini CLI ---
step "Verificando Gemini CLI..."
if command_exists gemini; then
    found "Gemini CLI encontrado"
else
    not_found "Gemini CLI nao instalado"
    echo "   Usado para: Interface de linha de comando do Google Gemini AI"
    echo "   Install: npm install -g @google/gemini-cli"
    echo ""
    if ask_confirm "Instalar Gemini CLI via npm?"; then
        if command_exists npm; then
            sudo npm install -g @google/gemini-cli
            found "Gemini CLI instalado"
        else
            error_msg "npm nao encontrado. Instale o Node.js primeiro."
        fi
    else
        echo -e "[SKIP] Gemini CLI nao sera instalado"
    fi
fi

# --- Taskmaster AI ---
step "Verificando Taskmaster AI..."
if command_exists taskmaster; then
    found "Taskmaster AI encontrado"
else
    not_found "Taskmaster AI nao instalado"
    echo "   Usado para: Gerenciamento de tarefas e automacao com IA"
    echo "   Install: npm install -g taskmaster-ai"
    echo ""
    if ask_confirm "Instalar Taskmaster AI via npm?"; then
        if command_exists npm; then
            sudo npm install -g taskmaster-ai
            found "Taskmaster AI instalado"
        else
            error_msg "npm nao encontrado. Instale o Node.js primeiro."
        fi
    else
        echo -e "[SKIP] Taskmaster AI nao sera instalado"
    fi
fi

# --- .NET SDK ---
step "Verificando .NET SDK..."
if command_exists dotnet; then
    DOTNET_VERSION=$(dotnet --version)
    if [[ "$DOTNET_VERSION" == 9.* ]]; then
        found ".NET $DOTNET_VERSION ja instalado"
    else
        not_found ".NET $DOTNET_VERSION encontrado (versao diferente da 9.x)"
        echo "   Recomendado: .NET 9 SDK para este projeto"
        echo "   Install: sudo apt-get install dotnet-sdk-9.0"
        echo ""
        if ask_confirm "Instalar .NET 9 SDK?"; then
            # Configurar repositorio Microsoft
            wget -q https://packages.microsoft.com/keys/microsoft.asc -O- | sudo gpg --dearmor -o /usr/share/keyrings/microsoft.gpg
            echo "deb [arch=amd64 signed-by=/usr/share/keyrings/microsoft.gpg] https://packages.microsoft.com/ubuntu/$(lsb_release -rs)/prod $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/dotnet.list
            sudo apt-get update
            sudo apt-get install -y dotnet-sdk-9.0
            found ".NET 9 SDK instalado"
        else
            echo -e "[SKIP] .NET 9 SDK nao sera instalado"
        fi
    fi
else
    not_found ".NET SDK nao instalado"
    echo "   Necessario para: Compilar e executar testes Reqnroll"
    echo "   Install: sudo apt-get install dotnet-sdk-9.0"
    echo ""
    if ask_confirm "Instalar .NET 9 SDK?"; then
        # Configurar repositorio Microsoft
        wget -q https://packages.microsoft.com/keys/microsoft.asc -O- | sudo gpg --dearmor -o /usr/share/keyrings/microsoft.gpg
        echo "deb [arch=amd64 signed-by=/usr/share/keyrings/microsoft.gpg] https://packages.microsoft.com/ubuntu/$(lsb_release -rs)/prod $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/dotnet.list
        sudo apt-get update
        sudo apt-get install -y dotnet-sdk-9.0
        found ".NET 9 SDK instalado"
    else
        echo -e "[SKIP] .NET 9 SDK nao sera instalado"
    fi
fi

# ============================================
# PROJETO WORKSHOP SBE
# ============================================

step "Verificando projeto WorkshopSBE..."

if [[ -f "$PROJECT_PATH/WorkshopSBE.sln" ]]; then
    found "Solution encontrada"
else
    echo -e "[AVISO] WorkshopSBE.sln nao encontrado em $PROJECT_PATH"
    echo "Pulando configuracao do projeto..."
    
    echo ""
    echo -e "${GREEN}========================================${NC}"
    echo -e "${GREEN}RESUMO DA INSTALACAO${NC}"
    echo -e "${GREEN}========================================${NC}"
    exit 0
fi

# Restaurar e instalar pacotes
step "Restaurando pacotes NuGet..."
dotnet restore "$PROJECT_PATH/WorkshopSBE.sln" --verbosity minimal
found "Pacotes restaurados"

step "Instalando pacotes Reqnroll e Expressium..."

SPECS_PROJECT="$PROJECT_PATH/Sbe.Specs/Sbe.Specs.csproj"

if [[ -f "$SPECS_PROJECT" ]]; then
    # Pacotes principais
    dotnet add "$SPECS_PROJECT" package Reqnroll --version 3.3.3 --verbosity quiet
    dotnet add "$SPECS_PROJECT" package Reqnroll.xUnit --version 3.3.3 --verbosity quiet
    dotnet add "$SPECS_PROJECT" package Expressium.LivingDoc --version 1.3.0 --verbosity quiet
    dotnet add "$SPECS_PROJECT" package Expressium.LivingDoc.ReqnrollPlugin --version 1.3.0 --verbosity quiet
    dotnet add "$SPECS_PROJECT" package xunit --version 2.8.1 --verbosity quiet
    dotnet add "$SPECS_PROJECT" package xunit.runner.visualstudio --version 2.5.6 --verbosity quiet
    dotnet add "$SPECS_PROJECT" package Microsoft.NET.Test.Sdk --version 17.8.0 --verbosity quiet
    dotnet add "$SPECS_PROJECT" package FluentAssertions --version 6.12.0 --verbosity quiet
    
    found "Pacotes Reqnroll e Expressium instalados"
else
    echo -e "[AVISO] Projeto Sbe.Specs nao encontrado"
fi

# reqnroll.json
step "Configurando reqnroll.json..."
REQNROLL_CONFIG_PATH="$PROJECT_PATH/Sbe.Specs/reqnroll.json"

REQNROLL_CONFIG='{
  "$schema": "https://schemas.reqnroll.net/reqnroll-config-latest.json",
  "formatters": {
    "expressium": {
      "outputFilePath": "LivingDoc.html",
      "outputFileTitle": "WorkshopSBE Tests"
    }
  }
}'

if [[ -f "$REQNROLL_CONFIG_PATH" ]]; then
    found "reqnroll.json ja existe"
else
    echo "$REQNROLL_CONFIG" > "$REQNROLL_CONFIG_PATH"
    found "reqnroll.json criado"
fi

# Verificar build
step "Verificando build..."
dotnet build "$SPECS_PROJECT" --verbosity minimal --no-restore > /dev/null 2>&1
if [[ $? -eq 0 ]]; then
    found "Build bem-sucedido"
else
    error_msg "Falha no build"
fi

# ============================================
# RESUMO
# ============================================
echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}INSTALACAO CONCLUIDA!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${CYAN}Ferramentas instaladas:${NC}"
command_exists node && echo -e "  [OK] Node.js $(node --version)"
command_exists gemini && echo -e "  [OK] Gemini CLI"
command_exists taskmaster && echo -e "  [OK] Taskmaster AI"
command_exists dotnet && echo -e "  [OK] .NET $(dotnet --version)"
echo ""
echo -e "${CYAN}Comandos uteis:${NC}"
echo "  dotnet test                    - Executa testes (gera LivingDoc.html)"
echo "  dotnet test --verbosity normal - Saida detalhada"
echo ""
echo -e "${YELLOW}Relatorio Expressium: Sbe.Specs/LivingDoc.html${NC}"

exit $ERROR_COUNT
