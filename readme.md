[日本語](#wezterm設定)｜[English](#wezterm-configuration)

# WezTerm設定

## 目次

- [導入](#導入)
- [WezTerm説明書](#wezterm説明書)
- [版本一覧](#版本一覧)
- [利用許諾](#利用許諾)

## 導入

本リポジトリを`$HOME/.config/wezterm`ディレクトリに複製する。`default`は希望するブランチ名やタグ名に置き換えること。ただし、先に`$HOME/.config/wezterm`ディレクトリの中に保存されているファイルを全て削除しておくこと。

```Bash
git clone -vb default https://github.com/possior/config-wezterm.git "$HOME/.config/wezterm"
```

複製したリポジトリを更新する。`default`は希望するブランチ名やタグ名に置き換えること。

```Bash
cd "$HOME/.config/wezterm"; git pull origin default
```

一部の設定は`installer.sh`スクリプトを実行して適切な位置に導入する必要がある。設定ファイルを上書き保存する場合は`-o`または`--overwrite`を、しない場合は`-p`または`--preserve`を指定すること。

```Bash
cd "$HOME/.config/wezterm"; chmod +x installer.sh; ./installer.sh
```

## WezTerm説明書

| 対象ファイル | 概要 |
| :--- | :--- |
| [`wezterm.lua`](./doc/wezterm.lua.md) | WezTermの標準設定ファイル。 |

## 版本一覧

| 版本号 | 統一資源位置指定子 |
| :---: | :--- |
| `01.02` | [リポジトリ](https://github.com/possior/config-wezterm/tree/ver.01.02.02/)、[リリース](https://github.com/possior/config-wezterm/releases/tag/ver.01.02.01/) |
| `01.01` | [リポジトリ](https://github.com/possior/config-wezterm/tree/ver.01.01.05/)、[リリース](https://github.com/possior/config-wezterm/releases/tag/ver.01.01.05/) |

## 利用許諾

[CC0 1.0 Universal](./license.txt)。全権留保せず。自己責任で使用せよ、保証なし。

# WezTerm Configuration

## Table of Contents

- [Installation](#installation)
- [WezTerm Documents](#wezterm-documents)
- [Version List](#version-list)
- [License](#license)

## Installation

Clone this repository at the directory `$HOME/.config/wezterm`. Replace `default` with a branch or tag name you desire. Ensure that you have deleted all the files saved in the directory `$HOME/.config/wezterm` in advance.

```Bash
git clone -vb default https://github.com/possior/config-wezterm.git "$HOME/.config/wezterm"
```

Update the cloned repository. Replace `default` with a branch or tag name you desire.

```Bash
cd "$HOME/.config/wezterm"; git pull origin default
```

Some configuration require execution of the `installer.sh` script to install them at an appropriate location. Specify `-o` or `--overwrite` when overwriting the configuration files or `-p` or `--preserve` when not. This script overwrites them by default.

```Bash
cd "$HOME/.config/wezterm"; chmod +x installer.sh; ./installer.sh
```

## WezTerm Documents

| Target File | Description |
| :--- | :--- |
| [`wezterm.lua`](./doc/wezterm.lua.md) | WezTerm's default configuration file. |

## Version List

| Version Number | Uniform Resource Locator |
| :---: | :--- |
| `01.02` | [repository](https://github.com/possior/config-wezterm/tree/ver.01.02.02/), [release](https://github.com/possior/config-wezterm/releases/tag/ver.01.02.01/) |
| `01.01` | [repository](https://github.com/possior/config-wezterm/tree/ver.01.01.05/), [release](https://github.com/possior/config-wezterm/releases/tag/ver.01.01.05/) |

## License

[CC0 1.0 Universal](./license.txt). No rights reserved. Use at your own risk, no warranty.

<!-- CC0. NO RIGHTS RESERVED. USE AT YOUR OWN RISK, NO WARRANTY. -->