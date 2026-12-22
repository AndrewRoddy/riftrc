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
| rift-formatter | conform.nvim: format on save with external formatters |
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
| rift-flipcase | `~` flips the case of the character under the cursor, or of the Visual selection |
| riftquire | vimquire for rift: `:Search`, `:SearchSources`, ... |
| rift-record | `:record` ... `:record` writes a `rift-replay` script of what you typed (keys from a Windows keyboard hook) |

noice.nvim needs no plugin: rift's command line is already a centered popup,
and `init.lua` sets it to 60 columns with a box border. For oil.nvim I use
rift's built-in explorer (`:f`).

## Installation

### 1. Tools needed

Rust (for cargo)
MSVC C++ build tools
Git

Verify they are installed
```powershell
cargo --version
git --version
```

### 2. Install rift

```powershell
cargo install monster-rift
```

Check it:
```powershell
rift --version      # rift v0.8.1 or newer
```

To update rift, just run `cargo install monster-rift` again

### 3. Go to rift's config folder and clone this config

Switch your directory to `cd ~\AppData\Roaming\rift`
If it doesn't exist you may need to do `cd ~\AppData\Roaming\` then `mkdir rift`

Then clone this repo with:
```powershell
git clone https://github.com/AndrewRoddy/riftrc.git riftrc
```

### 4. Create the top-level init.lua

Make a file called `init.lua` in `~\AppData\Roaming\rift` (next to `riftrc`, not
inside it) with this in it:

```lua
local cfg = (_rift_current_plugin_file or ""):gsub("\\", "/"):match("^(.*/)")
  or (rift.env.get("APPDATA"):gsub("\\", "/") .. "/rift/")
dofile(cfg .. "riftrc/init.lua")
```

If there's already an `init.lua` there, add these lines to it instead of
replacing it.

### 5. Install riftpm

riftpm is the plugin manager. From `~\AppData\Roaming\rift`:

```powershell
mkdir plugins
git clone https://github.com/Monster0506/riftpm.git plugins\riftpm
```

### 6. Install the plugins

Clone my plugins to `C:\Coding\rift-plugins`:

```powershell
cd C:\
mkdir Coding
git clone https://github.com/AndrewRoddy/rift-plugins.git C:\Coding\rift-plugins
```

Then link each plugin from `plugins.lua` into rift's `plugins` folder by
pasting this into PowerShell:

```powershell
$cfg = "$env:APPDATA\rift"
Get-Content "$cfg\riftrc\plugins.lua" |
  Select-String '^\s*mine\("([^"]+)"\)' |
  ForEach-Object {
    $name = $_.Matches[0].Groups[1].Value
    $link = "$cfg\plugins\$name"
    if (Test-Path $link) { "exists  $name" }
    else {
      New-Item -ItemType Junction -Path $link -Target "C:\Coding\rift-plugins\$name" | Out-Null
      "linked  $name"
    }
  }
```

To update the plugins later, run `git pull` in `C:\Coding\rift-plugins`.

If you put the plugins somewhere else, change `PLUGINS` at the top of
`plugins.lua` and the path in the command above.

Without `C:\Coding\rift-plugins`, `:PluginSync` in rift clones the plugins
from GitHub instead, but rift-comment, rift-splunk, rift-record and
rift-closetag aren't on GitHub on their own, so those won't install.

### 7. Check it works

Restart rift, then run:

```
:Plugins
```

Every plugin should show as installed. Try `gcc` (comments a line), `~` (flips
case), `<C-a>` (increments a number), Alt+a (leaves Insert mode).

### 8. Optional extras

Only needed for the feature listed.

| For | Install |
|---|---|
| Formatting Python | `pip install black` |
| Formatting JS/TS/JSON | `npm i -g prettier` |
| Formatting Rust | `rustup component add rustfmt` |
| Formatting C# | `dotnet tool install -g csharpier` |
| rift-rerun (Alt+r in the terminal) | Add `. "C:\Coding\rift-plugins\rift-rerun\rift-rerun.ps1"` to your PowerShell profile (`notepad $PROFILE`) |
| rift-drewgo-theme with `exact = true` | Neovim 0.10+ with tree-sitter parsers |
| riftquire (when it's turned back on) | A Stack Exchange key in `~\AppData\Roaming\rift\riftquire.env`: `STACKEXCHANGE_KEY=...` (free at stackapps.com/apps/oauth/register) |

### Adding or removing a plugin

1. Add it to `plugins.lua` (`mine("name")` for mine, `{ "owner/repo" }` for
   anyone else's), or comment it out to turn it off.
2. For `mine()`, rerun the link command from step 6. For `{ "owner/repo" }`,
   run `:PluginSync` in rift.
3. Put its options in `init.lua` with `rift.plugin.config("<name>", { ... })`.
4. Restart rift.

To remove one completely, also delete its folder in
`~\AppData\Roaming\rift\plugins`. Deleting a link there doesn't touch
`C:\Coding\rift-plugins`.

### Troubleshooting

- **`rift` not found after `cargo install`**: open a new terminal.
- **`link.exe not found` while installing rift**: install the MSVC C++ build
  tools.
- **A plugin doesn't load**: check `:Plugins`, check its folder is in
  `~\AppData\Roaming\rift\plugins`, and restart rift. Plugins made for rift 0.7
  don't work on 0.8.
- **Settings don't apply**: check `~\AppData\Roaming\rift\init.lua` exists
  (step 4).

## Testing

In `C:/Coding/rift-plugins`: `docs/tools/replay.sh <file> <keys>...` runs
rift headlessly with this config and prints the buffer, `docs/tests/join.sh`
checks rift-join against Neovim, and plugins with a `tests/` folder have
their own. See `docs/SPEC.md`.
