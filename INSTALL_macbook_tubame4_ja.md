# tmux-filetree インストール手順 (日本語)

このドキュメントは、`tmux-filetree` を以下2環境に導入する手順をまとめたものです。

- 1. この MacBook (macOS)
- 2. TUBAME 4.0 (個人利用、管理者権限なし想定)

`tmux-filetree` 本体は Lua スクリプトで、`tmux`・`tree`・`lua`(または `luajit`) が必要です。

## 1. MacBook (macOS) にインストールする

現在の実装は tmux の `pane_current_path` を使って追従するため、macOS でも Linux でも同じ使い方で動作します。

### 1-1. 依存パッケージの導入

Homebrew を使う前提:

```bash
brew update
brew install tmux tree lua
```

Lua 導入確認:

```bash
command -v lua || command -v luajit
```

上の確認で何も表示されない場合:

```bash
brew install lua
```

### 1-2. tmux-filetree のインストール

リポジトリ直下で実行:

```bash
cd /Users/ykmbp/Workspace/git/tmux-filetree
make PREFIX="$HOME/.local" install
```

PATH を通す（未設定なら `~/.zshrc` へ追記）:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

### 1-3. 起動方法

tmux の任意ペインで起動:

```bash
tmux-filetree
```

## 2. TUBAME 4.0 にインストールする (個人利用)

管理者権限なしで、`$HOME/.local` 配下へ導入する想定です。

### 2-1. ログイン

```bash
ssh <TUBAMEのユーザー名>@<TUBAMEのログインノード>
```

### 2-2. 依存コマンドの確認

```bash
command -v tmux
command -v lua || command -v luajit
command -v tree
```

足りない場合は module 環境で探索:

```bash
module avail tmux lua luajit tree
module load tmux
module load lua
module load tree
```

Lua 導入確認:

```bash
command -v lua || command -v luajit
```

### 2-3. ソース取得とインストール

```bash
cd $HOME
git clone https://github.com/<owner>/tmux-filetree.git
cd tmux-filetree
make PREFIX="$HOME/.local" install
```

PATH を通す（`~/.bashrc` または `~/.zshrc`）:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

### 2-4. 実行

```bash
tmux
tmux-filetree
```

補足:
- `tmux` の `pane_current_path` が使えるバージョンを前提にしています。
- 既定では `tree -C -L 1 %s` を実行します。表示深さを変える場合は `-c` オプションで指定してください。

## 動作確認チェックリスト

- `tmux-filetree -h` でヘルプ表示される
- tmux 上で起動するとファイル一覧が表示される
- アクティブペイン移動に追従して表示が切り替わる
