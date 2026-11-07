-- Optional mouse/touch-friendly UI (install.sh part 'mouseui'), loaded by init.lua if present.
-- Icons need a Nerd Font in Termux (~/.termux/font.ttf), which that part installs.
local btn = function(label, cmd)
  return { function() return label end, on_click = function() vim.cmd(cmd) end }
end

return {
  -- Clickable tabs at the top of the explorer, like VS Code's sidebar
  neotree = {
    sources = { "filesystem", "git_status", "buffers" },
    source_selector = {
      winbar = true,
      sources = {
        { source = "filesystem", display_name = " 󰉓 Files " },
        { source = "git_status", display_name = " 󰊢 Git " },
        { source = "buffers", display_name = " 󰈚 Open " },
      },
    },
  },
  -- Clickable "activity bar" buttons in the bottom status line
  lualine_sections = {
    lualine_a = {
      btn("󰙅 Explorer", "Neotree filesystem toggle left"),
      btn("󰊢 Git", "Neotree git_status toggle left"),
    },
    lualine_b = {
      btn(" Diff", "DiffviewOpen"),
      btn("󰊢 LazyGit", "LazyGit"),
      btn(" Terminal", "botright 12split | terminal"),
    },
    lualine_c = { "branch", "diff", "filename" },
  },
}
