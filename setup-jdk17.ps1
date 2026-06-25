<#
.SYNOPSIS
Instala e configura o JDK 17 no Windows para este projeto.

.DESCRIPTION
Este script verifica a versão atual do Java. Se o Java 17 não estiver disponível,
importa Eclipse Temurin JDK 17 via winget (quando disponível).

Após a instalação, ele define JAVA_HOME e atualiza o PATH na sessão atual.

Use:
  .\setup-jdk17.ps1

Após a execução, abra uma nova janela do PowerShell ou reinicie o terminal
para garantir que as variáveis de ambiente definidas com setx sejam aplicadas.
#>

function Get-JavaMajorVersion {
    $javaExe = Get-Command java -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty Source
    if (-not $javaExe) {
        return $null
    }

    $versionOutput = & "$javaExe" -version 2>&1 | Select-Object -First 1
    if ($versionOutput -match '"([0-9]+)(?:\.([0-9]+))?\.([0-9_]+)') {
        return [int]$matches[1]
    }

    if ($versionOutput -match '"1\.([0-9]+)\.([0-9_]+)') {
        return [int]$matches[1]
    }

    return $null
}

function Find-Jdk17Installation {
    $candidates = @(
        'C:\Program Files\Java',
        'C:\Program Files (x86)\Java',
        "$env:USERPROFILE\AppData\Local\Programs\Java"
    )

    foreach ($path in $candidates) {
        if (-not (Test-Path $path)) { continue }
        $dirs = Get-ChildItem -Path $path -Directory -ErrorAction SilentlyContinue
        foreach ($dir in $dirs) {
            if ($dir.Name -match 'temurin-17|jdk-17|jre-17|openjdk-17') {
                return $dir.FullName
            }
        }
    }

    return $null
}

Write-Host 'Verificando a versão atual do Java...' -ForegroundColor Cyan
$javaMajor = Get-JavaMajorVersion
if ($javaMajor -ge 17) {
    Write-Host "Java 17 ou superior já está instalado: versão $javaMajor" -ForegroundColor Green
} else {
    Write-Host 'Java 17 não encontrado no PATH.' -ForegroundColor Yellow
    if (Get-Command winget -ErrorAction SilentlyContinue) {
        Write-Host 'Tentando instalar Eclipse Temurin JDK 17 via winget...' -ForegroundColor Cyan
        winget install --id EclipseAdoptium.Temurin.17.JDK -e --silent
    } else {
        Write-Host 'winget não está disponível neste sistema.' -ForegroundColor Red
        Write-Host 'Por favor instale manualmente o JDK 17 a partir de:' -ForegroundColor Yellow
        Write-Host 'https://adoptium.net/'
        exit 1
    }
}

$jdkPath = Find-Jdk17Installation
if (-not $jdkPath) {
    Write-Host 'Não foi possível localizar automaticamente a instalação do JDK 17.' -ForegroundColor Red
    Write-Host 'Verifique o local de instalação e defina JAVA_HOME manualmente.'
    exit 1
}

Write-Host "JDK 17 encontrado em: $jdkPath" -ForegroundColor Green
Write-Host 'Atualizando JAVA_HOME e PATH para a sessão atual...' -ForegroundColor Cyan
$env:JAVA_HOME = $jdkPath
$env:Path = "$jdkPath\bin;$env:Path"
Write-Host "JAVA_HOME definido para: $env:JAVA_HOME" -ForegroundColor Green

Write-Host 'Deseja também configurar JAVA_HOME permanentemente para o usuário atual? [S/N]' -ForegroundColor Cyan
$answer = Read-Host
if ($answer -match '^[sS]') {
    setx JAVA_HOME "$jdkPath" | Out-Null
    Write-Host 'JAVA_HOME também foi definido permanentemente para o usuário atual.' -ForegroundColor Green
    Write-Host 'Abra uma nova janela do PowerShell para usar a variável permanente.' -ForegroundColor Yellow
}

Write-Host 'Execução final: verificando java e javac...' -ForegroundColor Cyan
& java -version
& javac -version

Write-Host 'Se o Java 17 estiver funcionando, execute:' -ForegroundColor Green
Write-Host '.\gradlew.bat clean test' -ForegroundColor Yellow
