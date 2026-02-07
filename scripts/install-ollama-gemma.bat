@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

:: ============================================================
:: Ollama + Gemma 3 12B Installer (Windows)
:: UI language auto-detected (Japanese / English)
:: ============================================================

set "OLLAMA_SETUP_URL=https://ollama.com/download/OllamaSetup.exe"
set "OLLAMA_SETUP=%TEMP%\OllamaSetup.exe"
set "OLLAMA_DIR=%LOCALAPPDATA%\Programs\Ollama"
set "OLLAMA_EXE=%OLLAMA_DIR%\ollama.exe"
set "MODEL_NAME=gemma3:12b"

:: Detect UI language (ja -> Japanese, else English)
for /f "delims=" %%i in ('powershell -NoProfile -Command "(Get-UICulture).TwoLetterISOLanguageName" 2^>nul') do set "LANG_ID=%%i"
if /i not "%LANG_ID%"=="ja" set "LANG_ID=en"

if "%LANG_ID%"=="ja" (
    set "MSG_TITLE=[Ollama + Gemma 3 12B インストーラー - Windows]"
    set "MSG_STEP1_INSTALL=Ollama をインストールしています..."
    set "MSG_STEP1_DOWNLOAD=ダウンロード:"
    set "MSG_STEP1_SILENT=インストールを実行しています（サイレント）..."
    set "MSG_STEP1_DONE=Ollama のインストールが完了しました。"
    set "MSG_STEP1_SKIP=Ollama は既にインストールされています。"
    set "MSG_ERR_DOWNLOAD=ダウンロードに失敗しました。ネットワークを確認してください。"
    set "MSG_ERR_NOEXE=インストール後に ollama.exe が見つかりません。手動でインストールしてください:"
    set "MSG_ERR_NOTFOUND=ollama が見つかりません:"
    set "MSG_STEP2_PULL=モデルをダウンロードしています（初回は数分かかります）..."
    set "MSG_ERR_PULL=モデルのダウンロードに失敗しました。"
    set "MSG_STEP2_SKIP=モデルは既にインストールされています。"
    set "MSG_DONE=完了しました。"
    set "MSG_USAGE=使い方"
    set "MSG_CHAT=チャットを開始:"
    set "MSG_API=API は次で利用:"
    set "MSG_HELP=ヘルプ:"
    set "MSG_TRAY=タスクバーに Ollama アイコンが出ている場合はバックグラウンドで稼働しています。"
) else (
    set "MSG_TITLE=[Ollama + Gemma 3 12B Installer - Windows]"
    set "MSG_STEP1_INSTALL=Installing Ollama..."
    set "MSG_STEP1_DOWNLOAD=Downloading:"
    set "MSG_STEP1_SILENT=Running installer (silent)..."
    set "MSG_STEP1_DONE=Ollama installation complete."
    set "MSG_STEP1_SKIP=Ollama is already installed."
    set "MSG_ERR_DOWNLOAD=Download failed. Check your network."
    set "MSG_ERR_NOEXE=ollama.exe not found after install. Install manually:"
    set "MSG_ERR_NOTFOUND=ollama not found:"
    set "MSG_STEP2_PULL=Downloading model (may take a few minutes on first run)..."
    set "MSG_ERR_PULL=Model download failed."
    set "MSG_STEP2_SKIP=Model is already installed."
    set "MSG_DONE=Done."
    set "MSG_USAGE=Usage"
    set "MSG_CHAT=Start chat:"
    set "MSG_API=API:"
    set "MSG_HELP=Help:"
    set "MSG_TRAY=Ollama runs in the background (check the taskbar icon)."
)

echo.
echo !MSG_TITLE!
echo.

:: Check if ollama is available
set "OLLAMA_CMD="
where ollama >nul 2>&1 && set "OLLAMA_CMD=ollama"
if not defined OLLAMA_CMD if exist "%OLLAMA_EXE%" set "OLLAMA_CMD=%OLLAMA_EXE%"

if not defined OLLAMA_CMD (
    echo [1/3] !MSG_STEP1_INSTALL!
    if not exist "%OLLAMA_DIR%" mkdir "%OLLAMA_DIR%" 2>nul

    echo      !MSG_STEP1_DOWNLOAD! %OLLAMA_SETUP_URL%
    powershell -NoProfile -ExecutionPolicy Bypass -Command ^
        "try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%OLLAMA_SETUP_URL%' -OutFile '%OLLAMA_SETUP%' -UseBasicParsing } catch { exit 1 }"
    if errorlevel 1 (
        echo ERROR: !MSG_ERR_DOWNLOAD!
        exit /b 1
    )

    echo      !MSG_STEP1_SILENT!
    start /wait "" "%OLLAMA_SETUP%" /SP- /VERYSILENT /NORESTART
    if not exist "%OLLAMA_EXE%" (
        echo ERROR: !MSG_ERR_NOEXE! https://ollama.com/download/windows
        exit /b 1
    )
    set "OLLAMA_CMD=%OLLAMA_EXE%"
    timeout /t 5 /nobreak >nul
    echo      !MSG_STEP1_DONE!
) else (
    echo [1/3] !MSG_STEP1_SKIP!
)

if not defined OLLAMA_CMD set "OLLAMA_CMD=%OLLAMA_EXE%"
echo %OLLAMA_CMD% | findstr /r "\\" >nul && if not exist "%OLLAMA_CMD%" (
    echo ERROR: !MSG_ERR_NOTFOUND! %OLLAMA_CMD%
    exit /b 1
)

echo.
"%OLLAMA_CMD%" list 2>nul | findstr /R /C:"^%MODEL_NAME% " >nul 2>&1
if errorlevel 1 (
    echo [2/3] !MSG_STEP2_PULL! ^(%MODEL_NAME%^)
    "%OLLAMA_CMD%" pull %MODEL_NAME%
    if errorlevel 1 (
        echo ERROR: !MSG_ERR_PULL!
        exit /b 1
    )
) else (
    echo [2/3] !MSG_STEP2_SKIP! ^(%MODEL_NAME%^)
)

echo.
echo [3/3] !MSG_DONE!
echo.
echo --- !MSG_USAGE! ---
echo   !MSG_CHAT!  ollama run %MODEL_NAME%
echo   !MSG_API!   http://localhost:11434
echo   !MSG_HELP!  ollama --help
echo.
echo !MSG_TRAY!
echo.
endlocal
exit /b 0
