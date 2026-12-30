param(
  [ValidateSet('codex', 'claude-code')]
  [string]$Agent = 'codex',
  [switch]$Yes
)

$ErrorActionPreference = 'Stop'
$repository = 'https://github.com/FiveHourLabs/myworks-skill/archive/refs/heads/main.zip'
$target = if ($Agent -eq 'codex') {
  Join-Path $HOME '.agents\skills\myworks'
} else {
  Join-Path $HOME '.claude\skills\myworks'
}

$tempRoot = Join-Path ([IO.Path]::GetTempPath()) ('myworks-install-' + [guid]::NewGuid().ToString('N'))
$archive = Join-Path $tempRoot 'myworks.zip'
$expanded = Join-Path $tempRoot 'expanded'

try {
  New-Item -ItemType Directory -Path $tempRoot -Force | Out-Null
  Write-Host 'Downloading MyWorks Skill from FiveHourLabs/myworks-skill'
  Invoke-WebRequest -Uri $repository -OutFile $archive
  Expand-Archive -LiteralPath $archive -DestinationPath $expanded -Force

  $sourceRoot = Get-ChildItem -LiteralPath $expanded -Directory |
    Where-Object { $_.Name -like 'myworks-skill-*' } |
    Select-Object -First 1
  if ($null -eq $sourceRoot) { throw 'The downloaded archive has an unexpected layout.' }
  $source = Join-Path $sourceRoot.FullName 'skills\myworks'
  if (-not (Test-Path (Join-Path $source 'SKILL.md'))) {
    throw 'The downloaded archive does not contain skills/myworks/SKILL.md.'
  }

  if (Test-Path $target) {
    if (-not $Yes) {
      $answer = Read-Host "Replace the existing MyWorks Skill at $target? [y/N]"
      if ($answer -notin @('y', 'Y', 'yes', 'YES')) {
        Write-Host 'Installation cancelled.'
        exit 0
      }
    }
    $backup = "$target.backup.$(Get-Date -Format yyyyMMddHHmmss)"
    Move-Item -LiteralPath $target -Destination $backup
    Write-Host "Previous installation backed up to $backup"
  }

  New-Item -ItemType Directory -Path (Split-Path -Parent $target) -Force | Out-Null
  Copy-Item -LiteralPath $source -Destination $target -Recurse -Force
  Write-Host "Installed MyWorks Skill for $Agent at $target"
  Write-Host 'Restart the client, then use $myworks in Codex or /myworks in Claude Code.'
}
finally {
  if (Test-Path $tempRoot) {
    Remove-Item -LiteralPath $tempRoot -Recurse -Force
  }
}
