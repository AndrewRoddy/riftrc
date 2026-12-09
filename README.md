# riftrc

My config for [rift](https://github.com/monster0506/rift), a vim-like modal
terminal text editor. `.riftrc` files aren't supported yet, so this is a Lua
plugin instead.

## Layout

The config is here; the plugins live in `C:/Coding/rift-plugins`.

```
%APPDATA%/rift/
  init.lua          rift runs this; it dofile()s riftrc/init.lua
  riftrc/           this repo
    init.lua        settings and keymaps, then hands plugins.lua to riftpm
    plugins.lua     the plugin list
  plugins/          where rift loads plugins from (not in this repo):
    riftpm/         the package manager
    <name>/         GitHub plugins cloned by riftpm, or junctions to
                    C:/Coding/rift-plugins/<name> for my own

C:/Coding/rift-plugins/
  <name>/           one plugin per folder, releasable on its own
  docs/             notes on rift, the porting plan, test tools (CLAUDE.md, SPEC.md)
```

## Plugins

`plugins.lua` lists them in load order. `mine("<name>")` loads my copy from
`C:/Coding/rift-plugins/<name>` (falling back to `AndrewRoddy/<name>` on
GitHub where that folder doesn't exist); `{ "AndrewRoddy/<name>" }` entries
are cloned by riftpm. Each plugin's README says how to pass options.

| Plugin | What it is |
|---|---|
| rift-comment | Comment.nvim: `gcc`, `gbc`, `gcip`, `gco`, ... |
| rift-closetag | vim-closetag: close HTML/XML/JSX tags as you type `>` |
| rift-conform | conform.nvim: format on save with external formatters |
| rift-drewgo-theme | My Neovim's syntax colors; `exact = true` highlights exactly like Neovim (asks a headless `nvim`), off in plugins.lua |
| rift-splunk | splunk-syntax.nvim: SPL highlighting |
| rift-indent | `>>` / `<<` line shifting |
| rift-autoindent | Enter (Insert), `o` and `O` keep the current line's indentation, one level deeper after `{` `(` `[`; `I` inserts at the first non-blank, like Neovim |
| rift-join | `J` / `gJ` join lines exactly like Neovim |
| rift-clipboard | `clipboard=unnamedplus`: yanks go to the system clipboard |
| rift-term-scroll | Scroll terminal history in terminal-normal mode: `k`/`j` at the edges, `<C-b>`/`<C-f>`, `<C-y>`/`<C-e>` |
| rift-fold | Indent folding with `zc` `zo` `za` `zR` `zM` |
| rift-increment | `<C-a>` / `<C-x>` add to / subtract from a number |
| rift-rerun | Alt+r / Alt+Shift+r re-run the last terminal commands (needs the PowerShell profile line in its README) |
| rift-jumplist | `<C-o>` / `<C-i>` jump list |
| riftquire | vimquire for rift: `:Search`, `:SearchSources`, ... |
| rift-record | `:record` ... `:record` writes a `rift-replay` script of what you typed (keys from a Windows keyboard hook) |

noice.nvim needs no plugin: rift's command line is already a centered popup,
and `init.lua` sets it to 60 columns with a box border. For oil.nvim I use
rift's built-in explorer (`:f`).

## Installing this config

Clone this repo to `%APPDATA%/rift/riftrc` and put this in
`%APPDATA%/rift/init.lua`:

```lua
local cfg = (_rift_current_plugin_file or ""):gsub("\\", "/"):match("^(.*/)")
  or (rift.env.get("APPDATA"):gsub("\\", "/") .. "/rift/")
dofile(cfg .. "riftrc/init.lua")
```

Then run `:PluginSync` to have riftpm clone the plugins into
`%APPDATA%/rift/plugins`. For my own plugins, `mine()` uses
`C:/Coding/rift-plugins/<name>` if it exists (link it in with
`mklink /J plugins\<name> C:\Coding\rift-plugins\<name>`), otherwise
`AndrewRoddy/<name>` from GitHub. The path is set at the top of `plugins.lua`.

## Testing

In `C:/Coding/rift-plugins`: `docs/tools/replay.sh <file> <keys>...` runs
rift headlessly with this config and prints the buffer, `docs/tests/join.sh`
checks rift-join against Neovim, and plugins with a `tests/` folder have
their own. See `docs/SPEC.md`.
