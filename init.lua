-- My rift config. %APPDATA%\rift\init.lua runs this.
local here = rift.env.get("APPDATA"):gsub("\\", "/") .. "/rift/riftrc/"

-- Alt+a takes me from insert to normal mode
rift.map.set("i", "<A-a>", "mode:normal", { desc = "Leave Insert mode" })

-- Alt+a takes me from terminal insert to terminal normal
rift.map.set("t", "<A-a>", "terminal:exit", { desc = "Leave terminal Insert mode" })

-- Esc / Alt+a leave Visual (v, V, Ctrl+V) in one press, like Neovim. rift's
-- first mode:normal only leaves Visual and keeps the selection highlighted
-- as a "banked" region; the second clears that.
local function exit_visual()
  rift.action.run("mode:normal")
  rift.action.run("mode:normal")
end
rift.map.set("v", "<Esc>", exit_visual, { desc = "Leave Visual mode and clear the selection" })
rift.map.set("v", "<A-a>", exit_visual, { desc = "Leave Visual mode and clear the selection" })

-- No glide animation
rift.opt.set("appearance.cursor_speed", 1.0)

-- noice.nvim: the command line is already a centered popup in rift; this
-- makes it a fixed 60 columns wide with a box border, like my noice setup.
rift.opt.set("command_line.width_ratio", 0.0)
rift.opt.set("command_line.min_width", 60)
rift.opt.set("command_line.borderstyle", "unicode")
rift.opt.set("quitonq", false)

-- Same background and foreground as my Neovim (#282820 / #EBDBB2).
rift.opt.set("appearance.theme", "gruvbox")

-- Plugins ---------------------------------------------------------------------
--
-- rift loads every plugin in %APPDATA%\rift\plugins. riftpm
-- (github.com/Monster0506/riftpm) clones the GitHub ones there; my own are
-- junctions to C:\Coding\rift-plugins. The list is in plugins.lua.
rift.plugin.config("riftpm", { plugins = dofile(here .. "plugins.lua") })

-- Options for my plugins.
rift.plugin.config("rift-formatter", {
  formatters_by_ft = { python = { "black" } },
  formatters = {
    -- rift-formatter reads stdout but can't write stdin, and black only
    -- prints to stdout when reading stdin. bin/black-stdout.cmd feeds it the file.
    black = { command = (here .. "bin/black-stdout.cmd"):gsub("/", "\\") },
  },
  filetypes = { py = "python", pyi = "python" },
})

-- Syntax colors from my Neovim config (#ff922f keywords, ...). `exact`
-- is off: it highlights exactly like Neovim by asking a headless nvim.
-- To turn it on, set `exact = true` and remove rift-splunk, which it covers.
rift.plugin.config("rift-drewgo-theme", {
  exact = false,
  -- What lua/nvimrc/treesitter.lua does besides queries: Splunk
  -- dashboards are XML with SPL injected, gated on the splunkxml filetype.
  nvim_init = [[
    vim.treesitter.language.register("xml", "splunkxml")
    vim.treesitter.query.add_predicate("splunkxml?", function(_, _, source)
      return type(source) == "number" and vim.bo[source].filetype == "splunkxml"
    end, { force = true })
  ]],
})
