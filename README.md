# Ollama + Gemma 3 12B Installer

- [日本語](#日本語)
- [English](#english)

---

## 日本語

Windows / macOS / Linux で Ollama と Gemma 3 12B をインストールして稼働させるスクリプトです。

**挙動**: 必要なもの（Ollama / モデル）が**なければインストール・pull**し、**既にあればそれを利用してスキップ**します。何度実行しても安全です。表示言語は環境に応じて日本語・英語で自動切り替えされます。

### 使い方

#### Windows

管理者権限は不要です。ダブルクリックまたはコマンドプロンプトから実行してください。

```batch
scripts\install-ollama-gemma.bat
```

- 初回: Ollama をダウンロード・サイレントインストールし、続けて `gemma3:12b` を pull します。
- 既に Ollama が入っている場合: 未取得なら `gemma3:12b` のみ pull します。

#### macOS / Linux

ターミナルで実行します。`curl` が必要です。

```bash
chmod +x scripts/install-ollama-gemma.sh
./scripts/install-ollama-gemma.sh
```

- 初回: 公式 [install.sh](https://ollama.com/install.sh) で Ollama を入れ、続けて `gemma3:12b` を pull します。
- 既に Ollama が入っている場合: 未取得なら `gemma3:12b` のみ pull します。

### インストール後の使い方

- **チャット**: `ollama run gemma3:12b`
- **API**: `http://localhost:11434`
- **ヘルプ**: `ollama --help`

### 要件

- **Windows**: Windows 10 以降。NVIDIA/AMD ドライバは GPU 利用時のみ必要。
- **macOS / Linux**: `curl` が利用できること。Linux では `zstd` が必要な場合あり。
- **Gemma 3**: 利用には [Kaggle で Gemma の利用許諾](https://www.kaggle.com/models/google/gemma) に同意する必要があります。

---

## English

Scripts to install and run Ollama with Gemma 3 12B on Windows, macOS, and Linux.

**Behaviour**: If Ollama or the model is missing, the script **installs or pulls** it. If already present, it **reuses and skips**. Safe to run multiple times. Messages are shown in Japanese or English based on the environment.

### Usage

#### Windows

No administrator rights required. Double-click or run from Command Prompt.

```batch
scripts\install-ollama-gemma.bat
```

- First run: Downloads and silently installs Ollama, then pulls `gemma3:12b`.
- If Ollama is already installed: Only pulls `gemma3:12b` if not yet present.

#### macOS / Linux

Run in a terminal. Requires `curl`.

```bash
chmod +x scripts/install-ollama-gemma.sh
./scripts/install-ollama-gemma.sh
```

- First run: Installs Ollama via the official [install.sh](https://ollama.com/install.sh), then pulls `gemma3:12b`.
- If Ollama is already installed: Only pulls `gemma3:12b` if not yet present.

### After installation

- **Chat**: `ollama run gemma3:12b`
- **API**: `http://localhost:11434`
- **Help**: `ollama --help`

### Requirements

- **Windows**: Windows 10 or later. NVIDIA/AMD drivers only needed for GPU use.
- **macOS / Linux**: `curl` available. On Linux, `zstd` may be required.
- **Gemma 3**: You must accept the [Gemma terms on Kaggle](https://www.kaggle.com/models/google/gemma) to use the model.
