@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 goto neednode
node -e "let v=process.versions.node.split('.').map(Number);if(v[0]!==24||v[1]<14)process.exit(1)"
if errorlevel 1 goto neednode
echo RuangLatih sedang dibuka. Jangan tutup jendela ini selama mencoba.
echo Jika perlu, buka http://127.0.0.1:3210 di browser.
start "" /b cmd /c "timeout /t 3 /nobreak >nul & start http://127.0.0.1:3210"
node server/start.mjs --demo
pause
exit /b
:neednode
echo Pasang Node.js 24 versi 24.14 atau lebih baru dalam seri 24 dari https://nodejs.org/
echo Buka kembali berkas ini setelah pemasangan selesai.
pause
