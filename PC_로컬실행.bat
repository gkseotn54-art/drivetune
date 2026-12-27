@echo off
setlocal
title DriveTune Local Server (Port 5500)

set "ROOT=%~dp0"
set "ENTRY=index.html"

if exist "%~dp0www\index.html" (
  set "ROOT=%~dp0www"
  set "ENTRY=index.html"
) else if exist "%~dp0DriveTune_APK_Project\www\index.html" (
  set "ROOT=%~dp0DriveTune_APK_Project\www"
  set "ENTRY=index.html"
) else if exist "%~dp0drivetune_player.html" (
  set "ROOT=%~dp0"
  set "ENTRY=drivetune_player.html"
)

cd /d "%ROOT%"
echo ========================================================
echo   DriveTune Local Server Starting on Port 5500
echo   URL: http://localhost:5500/%ENTRY%
echo   Keep this window open while listening to music.
echo ========================================================

start "" /min cmd /c "timeout /t 2 /nobreak >nul & start http://localhost:5500/%ENTRY%"

python --version >nul 2>nul
if %errorlevel%==0 (
  echo [OK] Starting server with Python...
  python -m http.server 5500 --bind 127.0.0.1
  goto :end
)

py --version >nul 2>nul
if %errorlevel%==0 (
  echo [OK] Starting server with Python Launcher...
  py -m http.server 5500 --bind 127.0.0.1
  goto :end
)

node -v >nul 2>nul
if %errorlevel%==0 (
  echo [OK] Starting server with Node.js...
  npx -y serve -l 5500 .
  goto :end
)

echo [OK] Starting built-in Windows PowerShell server...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$root = (Get-Location).Path; $listener = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, 5500); $listener.Start(); Write-Host 'Serving on http://localhost:5500/ (Close this window to stop)'; $mime = @{'.html'='text/html; charset=utf-8'; '.js'='application/javascript; charset=utf-8'; '.json'='application/json; charset=utf-8'; '.css'='text/css; charset=utf-8'; '.png'='image/png'; '.jpg'='image/jpeg'; '.svg'='image/svg+xml'; '.ico'='image/x-icon'}; try {   while ($true) {     $client = $listener.AcceptTcpClient();     try {       $stream = $client.GetStream();       $reader = New-Object System.IO.StreamReader($stream, [System.Text.Encoding]::ASCII);       $reqLine = $reader.ReadLine();       if ($reqLine) {         while (($hdr = $reader.ReadLine()) -ne '' -and $null -ne $hdr) {}         $parts = $reqLine.Split(' ');         $rawPath = if ($parts.Length -ge 2) { $parts[1].Split('?')[0] } else { '/' };         $relPath = [System.Uri]::UnescapeDataString($rawPath).TrimStart('/');         if ([string]::IsNullOrEmpty($relPath)) { $relPath = '%ENTRY%' };         $fullPath = [System.IO.Path]::GetFullPath((Join-Path $root $relPath));         if ($fullPath.StartsWith($root) -and (Test-Path -LiteralPath $fullPath -PathType Leaf)) {           $bytes = [System.IO.File]::ReadAllBytes($fullPath);           $ext = [System.IO.Path]::GetExtension($fullPath).ToLower();           $ct = if ($mime.ContainsKey($ext)) { $mime[$ext] } else { 'application/octet-stream' };           $header = [System.Text.Encoding]::ASCII.GetBytes(('HTTP/1.1 200 OK' + [char]13 + [char]10 + 'Content-Type: ' + $ct + [char]13 + [char]10 + 'Content-Length: ' + $bytes.Length + [char]13 + [char]10 + 'Connection: close' + [char]13 + [char]10 + [char]13 + [char]10));           $stream.Write($header, 0, $header.Length);           $stream.Write($bytes, 0, $bytes.Length);         } else {           $body = [System.Text.Encoding]::UTF8.GetBytes('404 Not Found');           $header = [System.Text.Encoding]::ASCII.GetBytes(('HTTP/1.1 404 Not Found' + [char]13 + [char]10 + 'Content-Length: ' + $body.Length + [char]13 + [char]10 + 'Connection: close' + [char]13 + [char]10 + [char]13 + [char]10));           $stream.Write($header, 0, $header.Length);           $stream.Write($body, 0, $body.Length);         }       }     } catch {} finally { $client.Close(); }   } } finally { $listener.Stop(); }"

:end
pause
