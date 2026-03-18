#Requires -RunAsAdministrator
<#
.SYNOPSIS
    Instala Node.js, Gemini CLI, Taskmaster AI, .NET 9 SDK, Reqnroll e Expressium em Windows
.DESCRIPTION
    Script de instalacao automatizada com confirmacao do usuario antes de cada instalacao
#>

param(
    [string]$ProjectPath = "."
)

$ErrorActionPreference = "Stop"

function Write-Step {
    param([string]$Message)
    Write-Host "`n==> $Message" -ForegroundColor Cyan
}

function Write-Found {
    param([string]$Message)
    Write-Host "[OK] $Message" -ForegroundColor Green
}

function Write-NotFound {
    param([string]$Message)
    Write-Host "[NAO ENCONTRADO] $Message" -ForegroundColor Yellow
}

function Write-ErrorMessage {
    param([string]$Message)
    Write-Host "[ERRO] $Message" -ForegroundColor Red
}

function Ask-Confirm {
    param([string]$Message)
    $response = Read-Host "$Message (s/n)"
    return $response -eq 's' -or $response -eq 'S'
}

function Test-CommandExists {
    param([string]$Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# ============================================
# VERIFICACAO DE ADMINISTRADOR
# ============================================
Write-Step "Verificando privilegios de administrador..."

$currentPrincipal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
$isAdmin = $currentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    Write-Host ""
    Write-Host "Este script requer privilegios de administrador para:" -ForegroundColor Yellow
    Write-Host "  - Instalar .NET SDK via winget"
    Write-Host "  - Instalar ferramentas globais"
    Write-Host ""
    
    if (Ask-Confirm "Deseja reiniciar o script como administrador?") {
        $scriptPath = $MyInvocation.MyCommand.Path
        Start-Process powershell -ArgumentList "-ExecutionPolicy Bypass", "-File", "`"$scriptPath`"", "-ProjectPath", "`"$ProjectPath`"" -Verb RunAs
        exit 0
    } else {
        Write-ErrorMessage "Privilegios de administrador necessarios. Encerrando."
        exit 1
    }
}

Write-Found "Executando como administrador"

# ============================================
# VERIFICACOES E INSTALACOES
# ============================================

# --- Node.js ---
Write-Step "Verificando Node.js..."
$nodeVersion = $null
if (Test-CommandExists "node") {
    $nodeVersion = node --version
    Write-Found "Node.js $nodeVersion encontrado"
} else {
    Write-NotFound "Node.js nao instalado"
    Write-Host "   Necessario para: Gemini CLI, Taskmaster AI e ferramentas de desenvolvimento"
    Write-Host "   Install: winget install OpenJS.NodeJS.LTS"
    Write-Host ""
    if (Ask-Confirm "Instalar Node.js LTS via winget?") {
        winget install OpenJS.NodeJS.LTS --accept-source-agreements --accept-package-agreements
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
        Write-Found "Node.js instalado"
    } else {
        Write-Host "[SKIP] Node.js nao sera instalado" -ForegroundColor Gray
    }
}

# --- Gemini CLI ---
Write-Step "Verificando Gemini CLI..."
$geminiInstalled = $false
if (Test-CommandExists "gemini") {
    $geminiVersion = gemini --version 2>$null
    if ($LASTEXITCODE -eq 0) {
        Write-Found "Gemini CLI $geminiVersion encontrado"
        $geminiInstalled = $true
    }
}
if (-not $geminiInstalled) {
    Write-NotFound "Gemini CLI nao instalado"
    Write-Host "   Usado para: Interface de linha de comando do Google Gemini AI"
    Write-Host "   Install: npm install -g @google/gemini-cli"
    Write-Host ""
    if (Ask-Confirm "Instalar Gemini CLI via npm?") {
        if (-not (Test-CommandExists "npm")) {
            Write-ErrorMessage "npm nao encontrado. Instale o Node.js primeiro."
        } else {
            npm install -g @google/gemini-cli
            Write-Found "Gemini CLI instalado"
        }
    } else {
        Write-Host "[SKIP] Gemini CLI nao sera instalado" -ForegroundColor Gray
    }
}

# --- Taskmaster AI ---
Write-Step "Verificando Taskmaster AI..."
$taskmasterInstalled = $false
if (Test-CommandExists "taskmaster") {
    $taskmasterVersion = taskmaster --version 2>$null
    if ($LASTEXITCODE -eq 0) {
        Write-Found "Taskmaster AI $taskmasterVersion encontrado"
        $taskmasterInstalled = $true
    }
}
if (-not $taskmasterInstalled) {
    Write-NotFound "Taskmaster AI nao instalado"
    Write-Host "   Usado para: Gerenciamento de tarefas e automacao com IA"
    Write-Host "   Install: npm install -g taskmaster-ai"
    Write-Host ""
    if (Ask-Confirm "Instalar Taskmaster AI via npm?") {
        if (-not (Test-CommandExists "npm")) {
            Write-ErrorMessage "npm nao encontrado. Instale o Node.js primeiro."
        } else {
            npm install -g taskmaster-ai
            Write-Found "Taskmaster AI instalado"
        }
    } else {
        Write-Host "[SKIP] Taskmaster AI nao sera instalado" -ForegroundColor Gray
    }
}

# --- .NET SDK ---
Write-Step "Verificando .NET SDK..."
$dotnetInstalled = $false
if (Test-CommandExists "dotnet") {
    $dotnetVersion = dotnet --version
    if ($dotnetVersion.StartsWith("9.")) {
        Write-Found ".NET $dotnetVersion ja instalado"
        $dotnetInstalled = $true
    } else {
        Write-NotFound ".NET $dotnetVersion encontrado (versao diferente da 9.x)"
        Write-Host "   Recomendado: .NET 9 SDK para este projeto"
        Write-Host "   Install: winget install Microsoft.DotNet.SDK.9"
        Write-Host ""
        if (Ask-Confirm "Instalar .NET 9 SDK?") {
            winget install Microsoft.DotNet.SDK.9 --accept-source-agreements --accept-package-agreements
            $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
            Write-Found ".NET 9 SDK instalado"
            $dotnetInstalled = $true
        } else {
            Write-Host "[SKIP] .NET 9 SDK nao sera instalado" -ForegroundColor Gray
        }
    }
}
if (-not $dotnetInstalled) {
    Write-NotFound ".NET SDK nao instalado"
    Write-Host "   Necessario para: Compilar e executar testes Reqnroll"
    Write-Host "   Install: winget install Microsoft.DotNet.SDK.9"
    Write-Host ""
    if (Ask-Confirm "Instalar .NET 9 SDK?") {
        winget install Microsoft.DotNet.SDK.9 --accept-source-agreements --accept-package-agreements
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
        Write-Found ".NET 9 SDK instalado"
    } else {
        Write-Host "[SKIP] .NET 9 SDK nao sera instalado" -ForegroundColor Gray
    }
}

# ============================================
# PROJETO WORKSHOP SBE
# ============================================

Write-Step "Verificando projeto WorkshopSBE..."

if (Test-Path "$ProjectPath\WorkshopSBE.sln") {
    Write-Found "Solution encontrada"
} else {
    Write-Host "[AVISO] WorkshopSBE.sln nao encontrado em $ProjectPath" -ForegroundColor Yellow
    Write-Host "Pulando configuracao do projeto..." -ForegroundColor Gray
    
    Write-Host "`n========================================" -ForegroundColor Green
    Write-Host "RESUMO DA INSTALACAO" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    exit 0
}

# Restaurar e instalar pacotes
Write-Step "Restaurando pacotes NuGet..."
dotnet restore "$ProjectPath\WorkshopSBE.sln" --verbosity minimal
Write-Found "Pacotes restaurados"

Write-Step "Instalando pacotes Reqnroll e Expressium..."

$specsProject = "$ProjectPath\Sbe.Specs\Sbe.Specs.csproj"

if (Test-Path $specsProject) {
    # Pacotes principais
    $packages = @(
        @{Name="Reqnroll"; Version="3.3.3"},
        @{Name="Reqnroll.xUnit"; Version="3.3.3"},
        @{Name="Expressium.LivingDoc"; Version="1.3.0"},
        @{Name="Expressium.LivingDoc.ReqnrollPlugin"; Version="1.3.0"},
        @{Name="xunit"; Version="2.8.1"},
        @{Name="xunit.runner.visualstudio"; Version="2.5.6"},
        @{Name="Microsoft.NET.Test.Sdk"; Version="17.8.0"},
        @{Name="FluentAssertions"; Version="6.12.0"}
    )
    
    foreach ($pkg in $packages) {
        dotnet add $specsProject package $pkg.Name --version $pkg.Version --verbosity quiet
    }
    
    Write-Found "Pacotes Reqnroll e Expressium instalados"
} else {
    Write-Host "[AVISO] Projeto Sbe.Specs nao encontrado" -ForegroundColor Yellow
}

# reqnroll.json
Write-Step "Configurando reqnroll.json..."
$reqnrollConfigPath = "$ProjectPath\Sbe.Specs\reqnroll.json"

$reqnrollConfig = @"
{
  `"`$schema`": `"https://schemas.reqnroll.net/reqnroll-config-latest.json`",
  `"formatters`": {
    `"expressium`": {
      `"outputFilePath`": `"LivingDoc.html`",
      `"outputFileTitle`": `"WorkshopSBE Tests`"
    }
  }
}
"@

if (Test-Path $reqnrollConfigPath) {
    Write-Found "reqnroll.json ja existe"
} else {
    Set-Content -Path $reqnrollConfigPath -Value $reqnrollConfig
    Write-Found "reqnroll.json criado"
}

# Verificar build
Write-Step "Verificando build..."
dotnet build "$ProjectPath\Sbe.Specs\Sbe.Specs.csproj" --verbosity minimal --no-restore | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Found "Build bem-sucedido"
} else {
    Write-ErrorMessage "Falha no build"
}

# ============================================
# RESUMO
# ============================================
Write-Host "`n========================================" -ForegroundColor Green
Write-Host "INSTALACAO CONCLUIDA!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Ferramentas instaladas:" -ForegroundColor Cyan
if (Test-CommandExists "node") { Write-Host "  [OK] Node.js $(node --version)" }
if (Test-CommandExists "gemini") { Write-Host "  [OK] Gemini CLI" }
if (Test-CommandExists "taskmaster") { Write-Host "  [OK] Taskmaster AI" }
if (Test-CommandExists "dotnet") { Write-Host "  [OK] .NET $(dotnet --version)" }
Write-Host ""
Write-Host "Comandos uteis:" -ForegroundColor Cyan
Write-Host "  dotnet test                    - Executa testes (gera LivingDoc.html)"
Write-Host "  dotnet test --verbosity normal - Saida detalhada"
Write-Host ""
Write-Host "Relatorio Expressium: Sbe.Specs\LivingDoc.html" -ForegroundColor Yellow
