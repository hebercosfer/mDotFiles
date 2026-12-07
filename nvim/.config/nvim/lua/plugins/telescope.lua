return {
  {
    "nvim-telescope/telescope.nvim",
    -- tag = "0.1.8",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
      "nvim-telescope/telescope-ui-select.nvim",
    },
    config = function()
      local telescope = require("telescope")
      local builtin = require("telescope.builtin")

      telescope.setup({
        pickers = {
          find_files = {
            theme = "ivy",
          },
          colorscheme = {
            theme = "ivy",
            enable_preview = true,
          },
        },
        extensions = {
          fzf = {},
          -- The locator in the Qt Creator style: a prompt in the bottom-left corner.
          controlk = {
            style = "cutie",
            -- Columns of the prompt and the list, or "auto" to match a sidebar on the left.
            cutie = { width = 60 },
            -- `g pattern  *.lua`: the same rg search as <leader>mg, inside the locator. The
            -- other pickers mapped below, as sources: nc, np, th, gd, gi.
            sources = vim.tbl_extend(
              "error",
              { multigrep = require("util.multigrep").source },
              require("util.controlk_sources")
            ),
          },
        },
      })

      telescope.load_extension("fzf")
      telescope.load_extension("ui-select")

      vim.keymap.set(
        "n",
        "<leader>fh",
        builtin.help_tags,
        { desc = "Telescope: [f]ind [h]elp tags" }
      )
      vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope: [f]ind [f]iles" })
      vim.keymap.set(
        "n",
        "<leader>k",
        "<cmd>Telescope controlk<cr>",
        { desc = "Telescope: Control[k] locator" }
      )
      vim.keymap.set(
        "n",
        "<leader>fr",
        builtin.resume,
        { desc = "Telescope: [f]ind files [r]esume" }
      )
      vim.keymap.set(
        "n",
        "<leader>fd",
        builtin.lsp_definitions,
        { desc = "Telescope: [f]ind [d]efinitions" }
      )
      vim.keymap.set(
        "n",
        "<leader>fs",
        builtin.lsp_document_symbols,
        { desc = "Telescope: [f]ind [s]ymbols" }
      )
      vim.keymap.set(
        "n",
        "<leader>fm",
        builtin.lsp_implementations,
        { desc = "Telescope: [f]ind i[m]plementations" }
      )

      vim.keymap.set("n", "<leader>fc", function()
        builtin.find_files({
          cwd = vim.fn.stdpath("config"),
        })
      end, { desc = "Telescope: [f]ind [c]onfig NeoVim files" })

      vim.keymap.set("n", "<leader>bf", builtin.buffers, { desc = "Telescope: [f]ind [b]uffers" })

      vim.keymap.set("n", "<leader>fn", function()
        builtin.find_files({
          cwd = vim.fs.joinpath(vim.fn.stdpath("data"), "lazy"),
        })
      end, { desc = "Telescope: [f]ind internal [n]eoVim files" })
      vim.keymap.set(
        { "n" },
        "<leader>cl",
        builtin.colorscheme,
        { desc = "Chose [c]o[l]ourschemes" }
      )

      require("util.multigrep").setup()
    end,
  },
}
