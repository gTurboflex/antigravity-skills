$ErrorActionPreference = 'Stop'

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$Src = Join-Path $ScriptDir 'plugins\office-documents'
$DestRoot = Join-Path $env:USERPROFILE '.gemini\config\plugins'
$Dest = Join-Path $DestRoot 'office-documents'

if (-not (Test-Path $Src)) {
  throw "Не найдена папка: $Src"
}

New-Item -ItemType Directory -Path $DestRoot -Force | Out-Null
if (Test-Path $Dest) {
  Remove-Item -Recurse -Force $Dest
}
Copy-Item -Path $Src -Destination $Dest -Recurse -Force

$Required = @(
  'plugin.json',
  'skills\docx\SKILL.md',
  'skills\pdf\SKILL.md',
  'skills\pptx\SKILL.md',
  'skills\xlsx\SKILL.md'
)

foreach ($rel in $Required) {
  $p = Join-Path $Dest $rel
  if (-not (Test-Path $p)) {
    throw "Отсутствует файл: $p"
  }
}

Write-Output "Готово! Плагин Office Documents (docx, pdf, pptx, xlsx) установлен в:"
Write-Output "  $Dest"
Write-Output "Откройте или перезапустите Antigravity, если плагин не появился в списке сразу."
