# dotfiles

設定ファイルと開発ツールのバージョンを [mise](https://mise.jdx.dev/) で管理する。

## セットアップ

前提: macOS に [Homebrew](https://brew.sh/) をインストールし、インストーラーの案内に従って `brew shellenv` を `~/.zprofile` に追加しておく。

```sh
# リポジトリは ~/dotfiles に置く（設定内のパスがこの場所を前提にしている）
git clone <repository-url> ~/dotfiles

brew install mise

# 初回はリンクがまだないので、設定ファイルの場所を指定する
export MISE_GLOBAL_CONFIG_FILE=~/dotfiles/config/mise/config.toml
mise bootstrap --dry-run        # 変更内容の確認
mise bootstrap                  # パッケージ、symlink、ツールをまとめて適用
unset MISE_GLOBAL_CONFIG_FILE

exec zsh
```

リンク先に実ファイルや実ディレクトリがあると、symlink の作成は停止する。内容を確認し、退避してから再実行する。

## マシン固有の設定

次のファイルはリポジトリで管理しないので、必要に応じて作成する。

- `~/.localrc`: 環境変数、`PATH`、トークンなど（`zsh/__init.zsh` が読み込む）
- `~/.gitconfig.local`: git のユーザー情報（`user.useConfigOnly` を有効にしているため、コミットに必要）

```ini
[user]
  name = Your Name
  email = you@example.com
```

## 日常の操作

設定内容は `config/mise/config.toml`（`~/.config/mise/config.toml`）にある。

| やりたいこと | 方法 |
|---|---|
| リンクの状態を確認 | `mise dotfiles status` |
| 管理するファイルを追加 | `[dotfiles]` に追記して `mise dotfiles apply` |
| ツールを追加・バージョン変更 | `mise use -g <tool>@<version>` |
| 設定どおりにツールを揃える | `mise install` |
| パッケージを追加 | `[bootstrap.packages]` に追記して `mise bootstrap packages apply` |
| パッケージの状態を確認 | `mise bootstrap packages status` |

### 注意

- `mise bootstrap packages prune` は、設定にないパッケージを削除することがある。実行前に必ず `--dry-run` で確認する。
