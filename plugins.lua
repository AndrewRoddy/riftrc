-- My plugins, for riftpm (github.com/Monster0506/riftpm). init.lua hands
-- this list to riftpm.
--
-- `{ "owner/repo" }` plugins are cloned into %APPDATA%\rift\plugins by
-- `:PluginSync`, and `:PluginUpdate` pulls changes.
--
-- `mine(name)` plugins are my local copies in C:/Coding/rift-plugins/<name>.
-- riftpm doesn't install those: rift loads them from a junction in
-- %APPDATA%\rift\plugins (mklink /J plugins\<name> C:\Coding\rift-plugins\<name>),
-- and riftpm only shows their status. On a machine without that folder,
-- mine() falls back to github.com/AndrewRoddy/<name>.
local PLUGINS = "C:/Coding/rift-plugins"

local function mine(name)
  if rift.fs.exists(PLUGINS .. "/" .. name .. "/init.lua") then
    return { name = name, dir = PLUGINS .. "/" .. name }
  end
  return { "AndrewRoddy/" .. name }
end

return {
  mine("rift-indent"),          -- `>>` / `<<` line shifting
  mine("rift-comment"),         -- Comment.nvim
  mine("rift-closetag"),        -- vim-closetag
  mine("rift-formatter"),         -- conform.nvim (options in init.lua)
  mine("rift-drewgo-theme"),    -- syntax colors from my Neovim config (options in init.lua)
  mine("rift-splunk"),          -- Splunk (SPL) highlighting
  mine("rift-autoindent"),      -- Enter / o / O keep the indent (deeper after `{`), `I` at the first non-blank
  mine("rift-join"),            -- `J` / `gJ` join lines like Neovim
  mine("rift-clipboard"),       -- clipboard=unnamedplus: yanks go to the system clipboard
  mine("rift-fold"),            -- zc/zo/za/zR/zM indent folding
  mine("rift-term-scroll"),     -- scroll terminal history with k/j/<C-b>/<C-f> after Alt+a
  mine("rift-increment"),       -- <C-a> / <C-x> add to / subtract from a number
  mine("rift-rerun"),           -- Alt+r / Alt+Shift+r re-run the last / second-last terminal command
  mine("rift-jumplist"),        -- <C-o> / <C-i> jump list
  mine("rift-flipcase"),        -- `~` flips case (Normal and Visual)
  mine("rift-record"),          -- :record ... :record writes a rift-replay script of your keys
  -- Off for now: not ported to rift 0.8 yet.
  -- mine("riftquire"),         -- vimquire for rift: :Search, :SearchSources, ...
  -- Off until they're updated upstream for rift 0.8's plugin API:
  -- { "Monster0506/rift-markdown" },      -- Markdown support
  -- { "Monster0506/rift-rust-analyzer" }, -- rust-analyzer support
}
