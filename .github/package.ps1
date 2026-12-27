param([Parameter(Mandatory)][ValidatePattern('^v\d+\.\d+\.\d+$')][string]$Tag)
$ErrorActionPreference = 'Stop'
$root = Join-Path $PSScriptRoot '..'
$stage = New-Item -ItemType Directory -Path (Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid()))
$bundle = New-Item -ItemType Directory -Path "$stage/OpenChamber-RU"
$files = New-Item -ItemType Directory -Path "$bundle/files"
New-Item -ItemType Directory "$files/i18n/messages" | Out-Null
$notice = Get-Content "$root/LICENSE" -Raw
foreach ($action in 'install','uninstall') {
  $label = if ($action -eq 'install') { 'Установить' } else { 'Удалить' }
  $base = "$action-desktop-ru"
  $cmd = (Get-Content "$root/$base.cmd" -Raw).Replace('%SCRIPT_DIR%', '%SCRIPT_DIR%files\')
  [IO.File]::WriteAllText("$bundle/$label.cmd", $cmd.Replace("`r`n", "`n").Replace("`n", "`r`n"), [Text.Encoding]::ASCII)
  $script = Get-Content "$root/$base.ps1" -Raw
  "<#`n$notice`n#>`n$script" | Set-Content "$files/$base.ps1" -Encoding utf8BOM
}
Copy-Item "$root/i18n/messages/ru.ts","$root/i18n/messages/ru.settings.ts" "$files/i18n/messages"
$zip = Join-Path $PWD "OpenChamber-RU-$Tag.zip"
[IO.Compression.ZipFile]::CreateFromDirectory($stage.FullName, $zip)
Write-Host $zip
