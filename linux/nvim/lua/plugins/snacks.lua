return {
  {
    "folke/snacks.nvim",
    lazy = false,
    opts = {
      picker = {
        enabled = true,
      },
      terminal = {
        enabled = true,
      },
      dashboard = {
        enabled = true,
        header = [[
     ███████╗██╗   ██╗ ██████╗██╗  ██╗
     ██╔════╝██║   ██║██╔════╝██║  ██║
     █████╗  ██║   ██║██║     ███████║
     ██╔══╝  ╚██╗ ██╔╝██║     ██╔══██║
     ███████╗ ╚████╔╝ ╚██████╗██║  ██║
     ╚══════╝  ╚═══╝   ╚═════╝╚═╝  ╚═╝

   ╔══════════════════════════════════╗
   ║  hecho con ♥ por big-pickle      ║
   ║  gracias a opencode              ║
   ╚══════════════════════════════════╝
        ]],
        sections = {
          { section = "header" },
          {
            pane = 2,
            section = "terminal",
            cmd = "colorscript -e square",
            height = 5,
            padding = 1,
          },
          { section = "keys", gap = 1, padding = 1 },
          { pane = 2, icon = " ", title = "Archivos recientes", section = "recent_files", indent = 2, padding = 1 },
          { pane = 2, icon = " ", title = "Proyectos", section = "projects", indent = 2, padding = 1 },
          {
            pane = 2,
            icon = " ",
            title = "Git Status",
            section = "terminal",
            enabled = function()
              return Snacks.git.get_root() ~= nil
            end,
            cmd = "git status --short --branch --renames",
            height = 5,
            padding = 1,
            ttl = 5 * 60,
            indent = 3,
          },
          { section = "startup" },
        },
      },
      notifier = { enabled = false },
      indent = { enabled = false },
      statuscolumn = { enabled = false },
      words = { enabled = false },
    },
  },
}
