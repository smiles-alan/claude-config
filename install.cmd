@echo off
chcp 65001 >nul
setlocal
set DST=%USERPROFILE%\.claude
set SRC=%~dp0

echo [1/4] copying config...
if not exist "%DST%" mkdir "%DST%"
if exist "%DST%\settings.json" copy /Y "%DST%\settings.json" "%DST%\settings.json.bak" >nul
if exist "%SRC%settings.local.json" (
  copy /Y "%SRC%settings.local.json" "%DST%\settings.json" >nul
) else (
  copy /Y "%SRC%settings.json" "%DST%\settings.json" >nul
)
copy /Y "%SRC%keybindings.json" "%DST%\" >nul
if exist "%SRC%CLAUDE.md" copy /Y "%SRC%CLAUDE.md" "%DST%\" >nul

echo [2/4] copying memory...
set MEM=%DST%\projects\C--Users-%USERNAME%\memory
if not exist "%MEM%" mkdir "%MEM%"
xcopy /E /I /Y /Q "%SRC%projects\C--Users-lenovo\memory" "%MEM%" >nul

where claude >nul 2>nul
if errorlevel 1 (
  echo.
  echo [!] claude not found. Install first: npm i -g @anthropic-ai/claude-code
  pause
  exit /b 1
)

echo [3/4] installing plugins...
call claude plugin marketplace add anthropics/claude-plugins-official
call claude plugin marketplace add DietrichGebert/ponytail
call claude plugin install superpowers@claude-plugins-official
call claude plugin install github@claude-plugins-official
call claude plugin install ponytail@ponytail

echo [4/4] adding MCP servers...
call claude mcp add -s user -e GODOT_PATH=D:\tool\godot\Godot_v4.6.1-stable_win64.exe godot -- npx @coding-solo/godot-mcp
if exist "C:\Users\lenovo\OneDrive\Desktop\claudeCodeTest\.claude\tools\excel-mcp\mcp-excel.exe" (
  call claude mcp add -s user excel -- "C:\Users\lenovo\OneDrive\Desktop\claudeCodeTest\.claude\tools\excel-mcp\mcp-excel.exe"
) else (
  echo    skip excel: exe not at original path
)
call claude mcp add -s user word-mcp -- npx -y @knorq/docx-mcp-server

findstr /C:PUT_YOUR_DEEPSEEK_KEY_HERE "%DST%\settings.json" >nul 2>nul
if not errorlevel 1 goto keys_ok
echo.
echo [!] settings.json has placeholder keys. Notepad opens now - paste both values.
notepad "%DST%\settings.json"
:keys_ok
echo.
echo Done. Reopen terminal and run: claude
pause
