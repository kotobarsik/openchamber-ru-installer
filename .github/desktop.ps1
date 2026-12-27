$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true
$version = $env:TAG.Substring(1)
$name = "OpenChamber-$version-win-x64.exe"
if (!$env:DIGEST) { throw "Нет файла или SHA-256 для $name" }
$work = Join-Path $env:RUNNER_TEMP 'desktop-test'
New-Item -ItemType Directory $work | Out-Null
$exe = Join-Path $work $name
curl.exe -fsSL --retry 3 "https://github.com/openchamber/openchamber/releases/download/$env:TAG/$name" -o $exe
if ("sha256:$((Get-FileHash $exe).Hash)" -ne $env:DIGEST) { throw 'SHA-256 не совпадает' }
7z x $exe "-o$work" -r 'app-64.7z' | Out-Null
$archive = Get-ChildItem $work -Recurse -Filter app-64.7z | Select-Object -First 1
if (!$archive) { throw 'Не найден app-64.7z' }
$app = Join-Path $work 'app'
7z x $archive.FullName "-o$app" 'OpenChamber.exe' 'resources\web-dist\*' | Out-Null
$web = Join-Path $app 'resources\web-dist'
function Get-WebManifest {
  Get-ChildItem $web -Recurse -File | Get-FileHash | ForEach-Object {
    if ($_.Path -eq "$web\assets\.ru-patch.json") {
      # Each installation records a new timestamp.
      Get-Content -LiteralPath $_.Path -Raw | ConvertFrom-Json | Select-Object * -ExcludeProperty date | ConvertTo-Json -Compress
    } else { "$($_.Path) $($_.Hash)" }
  }
}
$original = Get-WebManifest
if (!$original) { throw 'Нет файлов интерфейса' }
foreach ($pass in 1,2) {
  powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -File ./install-desktop-ru.ps1 -OpenChamberPath $app
  $chunks = @(Get-ChildItem "$web\assets" -Filter 'ru-*.js')
  if ($chunks.Count -ne 1) { throw 'Ожидался один русский модуль' }
  $current = Get-WebManifest
  if ($pass -eq 1) { $patched = $current }
  elseif ($diff = Compare-Object $patched $current) {
    $diff | Select-Object -First 10 | Format-List
    throw 'Повторная установка изменила файлы'
  }
}
powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -File ./uninstall-desktop-ru.ps1 -OpenChamberPath $app
if (Compare-Object $original (Get-WebManifest)) { throw 'Исходные файлы не восстановлены' }
"Windows x64 $version — установка, повторная установка и восстановление $($original.Count) файлов прошли успешно." >> $env:GITHUB_STEP_SUMMARY
