#!/bin/sh
# ============================================================
# Ollama + Gemma 3 12B Installer (macOS / Linux)
# Language auto-detected from LANG/LC_ALL (Japanese / English)
# ============================================================

set -e

OLLAMA_INSTALL_URL="https://ollama.com/install.sh"
MODEL_NAME="gemma3:12b"

# Detect language: ja* -> Japanese, else English
detect_lang() {
    _lang="${LANG:-${LC_ALL:-en_US}}"
    case "$_lang" in
        ja*) echo "ja";;
        *)   echo "en";;
    esac
}

LANG_ID=$(detect_lang)

if [ "$LANG_ID" = "ja" ]; then
    MSG_TITLE="[Ollama + Gemma 3 12B インストーラー - macOS / Linux]"
    MSG_STEP1_INSTALL="Ollama をインストールしています..."
    MSG_ERR_CURL="curl が必要です。先に curl をインストールしてください。"
    MSG_STEP1_DONE="Ollama のインストールが完了しました。"
    MSG_STEP1_SKIP="Ollama は既にインストールされています。"
    MSG_ERR_NOTFOUND="ollama コマンドが見つかりません。シェルを再起動するか、PATH を確認してください。"
    MSG_STEP2_PULL="モデルをダウンロードしています（初回は数分かかります）..."
    MSG_STEP2_SKIP="モデルは既にインストールされています。"
    MSG_DONE="完了しました。"
    MSG_USAGE="使い方"
    MSG_CHAT="チャットを開始:"
    MSG_API="API は次で利用:"
    MSG_HELP="ヘルプ:"
else
    MSG_TITLE="[Ollama + Gemma 3 12B Installer - macOS / Linux]"
    MSG_STEP1_INSTALL="Installing Ollama..."
    MSG_ERR_CURL="curl is required. Please install curl first."
    MSG_STEP1_DONE="Ollama installation complete."
    MSG_STEP1_SKIP="Ollama is already installed."
    MSG_ERR_NOTFOUND="ollama command not found. Restart the shell or check PATH."
    MSG_STEP2_PULL="Downloading model (may take a few minutes on first run)..."
    MSG_STEP2_SKIP="Model is already installed."
    MSG_DONE="Done."
    MSG_USAGE="Usage"
    MSG_CHAT="Start chat:"
    MSG_API="API:"
    MSG_HELP="Help:"
fi

echo ""
echo "$MSG_TITLE"
echo ""

# 1) Install Ollama if not present
if ! command -v ollama >/dev/null 2>&1; then
    echo "[1/3] $MSG_STEP1_INSTALL"
    if ! command -v curl >/dev/null 2>&1; then
        echo "ERROR: $MSG_ERR_CURL"
        exit 1
    fi
    curl -fsSL "$OLLAMA_INSTALL_URL" | sh
    export PATH="/usr/local/bin:$PATH"
    if [ -d "/Applications/Ollama.app" ]; then
        export PATH="/Applications/Ollama.app/Contents/Resources:$PATH"
    fi
    echo "      $MSG_STEP1_DONE"
else
    echo "[1/3] $MSG_STEP1_SKIP"
fi

# Ensure ollama is in PATH for this session
if ! command -v ollama >/dev/null 2>&1; then
    if [ -x "/usr/local/bin/ollama" ]; then
        export PATH="/usr/local/bin:$PATH"
    elif [ -x "/Applications/Ollama.app/Contents/Resources/ollama" ]; then
        export PATH="/Applications/Ollama.app/Contents/Resources:$PATH"
    else
        echo "ERROR: $MSG_ERR_NOTFOUND"
        exit 1
    fi
fi

# 2) Pull model if not present
echo ""
if ollama list 2>/dev/null | grep -q "^${MODEL_NAME}[[:space:]]"; then
    echo "[2/3] $MSG_STEP2_SKIP ($MODEL_NAME)"
else
    echo "[2/3] $MSG_STEP2_PULL ($MODEL_NAME)"
    ollama pull "$MODEL_NAME"
fi

echo ""
echo "[3/3] $MSG_DONE"
echo ""
echo "--- $MSG_USAGE ---"
echo "  $MSG_CHAT  ollama run $MODEL_NAME"
echo "  $MSG_API   http://localhost:11434"
echo "  $MSG_HELP  ollama --help"
echo ""
