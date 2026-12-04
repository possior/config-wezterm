[日本語](#wezterm説明書)｜[English](#wezterm-document)｜[`wezterm.lua`](../src/wezterm.lua)

# WezTerm説明書

以下のLuaスクリプトは、`wezterm`モジュールを読み込み、それを`wezterm`変数に格納する。`wezterm`モジュールを読み込むことで、設定ファイルからWezTermの設定を管理できるようになる。

- WezTerm公式説明書：[`wezterm` module](https://wezterm.org/config/lua/wezterm/index.html)。

```Lua
-- https://wezterm.org/config/lua/wezterm/index.html
local wezterm = require("wezterm")
```

# WezTerm Document

The Lua script below loads the `wezterm` module and stores it in the `wezterm` variable. By loading the `wezterm` module, you can control the WezTerm configuration from your configuration file.

- WezTerm official document: [`wezterm` module](https://wezterm.org/config/lua/wezterm/index.html).

```Lua
local wezterm = require("wezterm")
```

<!-- CC0. NO RIGHTS RESERVED. USE AT YOUR OWN RISK, NO WARRANTY. -->