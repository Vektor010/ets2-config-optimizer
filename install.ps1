# Установка готовых настроек ETS2 (с автоматическим бэкапом)
$ErrorActionPreference = "Stop"

$etsDir = Join-Path ([Environment]::GetFolderPath("MyDocuments")) "Euro Truck Simulator 2"
if (-not (Test-Path $etsDir)) {
    Write-Error "Папка Euro Truck Simulator 2 не найдена: $etsDir"
    exit 1
}

if (Get-Process -Name "eurotrucks2" -ErrorAction SilentlyContinue) {
    Write-Warning "Сначала закрой Euro Truck Simulator 2 и запусти скрипт заново."
    exit 1
}

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$backupDir = Join-Path $etsDir ("backup_" + (Get-Date -Format "yyyyMMdd_HHmmss"))
New-Item -ItemType Directory -Force -Path $backupDir | Out-Null

# 1. Глобальные файлы
foreach ($f in @("config.cfg", "live_streams.sii", "global_controls.sii")) {
    $target = Join-Path $etsDir $f
    if (Test-Path $target) { Copy-Item $target (Join-Path $backupDir $f) -Force }
    $src = Join-Path "$scriptDir\configs\global" $f
    if (Test-Path $src) { Copy-Item $src $target -Force }
}

# 2. Файлы профиля (для всех локальных профилей в Documents\Euro Truck Simulator 2\profiles)
$profilesRoot = Join-Path $etsDir "profiles"
if (Test-Path $profilesRoot) {
    $profiles = Get-ChildItem -Path $profilesRoot -Directory
    foreach ($prof in $profiles) {
        $profBackup = Join-Path $backupDir ("profile_" + $prof.Name)
        New-Item -ItemType Directory -Force -Path $profBackup | Out-Null
        foreach ($f in @("config.cfg", "config_local.cfg", "controls.sii")) {
            $target = Join-Path $prof.FullName $f
            if (Test-Path $target) { Copy-Item $target (Join-Path $profBackup $f) -Force }
            $src = Join-Path "$scriptDir\configs\profile" $f
            if (Test-Path $src) { Copy-Item $src $target -Force }
        }
    }
}

Write-Host "Готово! Настройки, радио и раскладка установлены. Бэкап сохранён в: $backupDir" -ForegroundColor Green
