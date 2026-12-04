[日本語](#wezterm説明書)｜[English](#wezterm-document)｜[`wezterm.lua`](../src/wezterm.lua)

# WezTerm説明書

## 標準設定ファイル

WezTermは標準で`$HOME/.config/wezterm/wezterm.lua`ファイルを設定ファイルとして読み込む。このパスは`WEZTERM_CONFIG_FILE`環境変数により変更できる。

以下のLuaスクリプトは、`src`ディレクトリ内の`wezterm.lua`設定ファイルを読み込み、それを`config`変数に格納して、これを出力する。

```Lua
local config = require("src.wezterm")
return config
```

## メイン設定ファイル

以下のLuaスクリプトは、`wezterm`モジュールを読み込み、それを`wezterm`変数に格納する。`wezterm`モジュールを読み込むことで、設定ファイルからWezTermの設定を管理できるようになる。

- WezTerm公式説明書：[`wezterm` module](https://wezterm.org/config/lua/wezterm/index.html)。

```Lua
local wezterm = require("wezterm")
```

以下のLuaスクリプトは、`wezterm.action`ヘルパーを`action`変数に格納する。

- WezTerm公式説明書：[`wezterm.action`](https://wezterm.org/config/lua/wezterm/action.html)。

```Lua
local action = wezterm.action
```

以下のLuaスクリプトは、設定構築オブジェクトを`config`変数に格納する。最後にその`config`変数を出力する。

- WezTerm公式説明書：[`wezterm.config_builder()`](https://wezterm.org/config/lua/wezterm/config_builder.html)

```Lua
local config = wezterm.config_builder()
-- WezTermの設定を設定構築オブジェクトに入力する。
return config
```

以下のLuaスクリプトは、設定ファイルに変更が有った時に自動でその設定を再読み込みする`automatically_reload_config`設定を設定する。

- WezTerm公式説明書：[`automatically_reload_config`](https://wezterm.org/config/lua/config/automatically_reload_config.html)。

```Lua
config.automatically_reload_config = true
```

以下のLuaスクリプトは、`colors`設定で色彩を設定する。16色の基調色を`colors.ansi`と`colors.brights`により定義する。背景色を`background`で、前面色を`foreground`で定義する。最後に`colors`設定を`config`オブジェクトに格納する。

- WezTerm公式説明書：[`colors`](https://wezterm.org/config/lua/config/colors.html)。
- WezTerm公式説明書：[`Colors & Appearance`](https://wezterm.org/config/appearance.html)。

```Lua
local colors = {}
colors.ansi = {"#000000", "#005700", "#006300", "#006F00", "#007B00", "#008700", "#009300", "#009F00"}
colors.brights = {"#00AB00", "#00B700", "#00C300", "#00CF00", "#00DB00", "#00E700", "#00F300", "#00FF00"}
colors.background = colors.ansi[1]
colors.foreground = colors.brights[8]
config.colors = colors
```

# WezTerm Document

## Default Configuration File

WezTerm loads the `$HOME/.config/wezterm/wezterm.lua` file as the configuration file by default. You can change this path by the `WEZTERM_CONFIG_FILE` environmental variable.

The Lua script below loads the `wezterm.lua` configuration file in the `src` directory, stores its contents in the `config` variable, and outputs it.

```Lua
local config = require("src.wezterm")
return config
```

## Main Configuration File

The Lua script below loads the `wezterm` module and stores it in the `wezterm` variable. By loading the `wezterm` module, you can control the WezTerm configuration from your configuration file.

- WezTerm official document: [`wezterm` module](https://wezterm.org/config/lua/wezterm/index.html).

```Lua
local wezterm = require("wezterm")
```

The Lua script below stores the `wezterm.action` helper in the `action` variable.

- WezTerm official document: [`wezterm.action`](https://wezterm.org/config/lua/wezterm/action.html).

```Lua
local action = wezterm.action
```

The Lua script below stores the configuration builder object in the `config` variable. It outputs the `config` variable at the end.

- WezTerm official document: [`wezterm.config_builder()`](https://wezterm.org/config/lua/wezterm/config_builder.html)

```Lua
local config = wezterm.config_builder()
-- Input the WezTerm settings in the configuration builder object.
return config
```

The Lua script below configures the setting `automatically_reload_config` that automatically reloads configuration when there is change in the configuration file(s).

- WezTerm official document: [`automatically_reload_config`](https://wezterm.org/config/lua/config/automatically_reload_config.html).

```Lua
config.automatically_reload_config = true
```

The Lua script below configures the colors in the setting `colors`. This defines the 16 basic colors by `colors.ansi` and `colors.brights`. This defines the background as `background` and foreground as `foreground`. Finally, it stores the setting `colors` in the `config` object.

- WezTerm official document: [`colors`](https://wezterm.org/config/lua/config/colors.html).
- WezTerm official document: [`Colors & Appearance`](https://wezterm.org/config/appearance.html).

```Lua
local colors = {}
colors.ansi = {"#000000", "#005700", "#006300", "#006F00", "#007B00", "#008700", "#009300", "#009F00"}
colors.brights = {"#00AB00", "#00B700", "#00C300", "#00CF00", "#00DB00", "#00E700", "#00F300", "#00FF00"}
colors.background = colors.ansi[1]
colors.foreground = colors.brights[8]
config.colors = colors
```

<!-- CC0. NO RIGHTS RESERVED. USE AT YOUR OWN RISK, NO WARRANTY. -->