return {
    {
        "tpope/vim-fugitive",
        lazy = false,
        keys = {
            { "<leader>gs",  ":Git<CR>" },          -- like git status
            { "<leader>gdd", ":Gvdiffsplit<CR>" },  -- git diff current file
            { "<leader>gdl", ":Git difftool<CR>" }, -- git diff output into quickfix list
            { "<leader>gm",  ":Gvdiffsplit!<CR>" }, -- git diff and merge current file
            { "<leader>ga",  ":diffget //2<CR>" },
            { "<leader>g;",  ":diffget //3<CR>" },
            { "<leader>gc",  ":0Gclog<CR>" }, -- commit history of current file into quickfix list
        },
        -- config = function()
        -- vim.api.nvim_create_user_command("Review", ":lua require('mappings').git_review(<q-args>)", { nargs = "?" })
        -- end,
    },
    {
        "harrisoncramer/gitlab.nvim",
        dependencies = {
            "MunifTanjim/nui.nvim",
            "nvim-lua/plenary.nvim",
            "sindrets/diffview.nvim",
            "stevearc/dressing.nvim",                                -- Recommended but not required. Better UI for pickers.
            "nvim-tree/nvim-web-devicons",                           -- Recommended but not required. Icons in discussion tree.
        },
        build = function() require("gitlab.server").build(true) end, -- Builds the Go binary
        config = function()
            require("gitlab").setup()
            vim.api.nvim_create_user_command("Review", ":lua require(\"gitlab\").review()", {})
            vim.api.nvim_create_user_command("ChooseMR", ":lua require(\"gitlab\").choose_merge_request()", {})
        end,
    },

    {
        "lewis6991/gitsigns.nvim",
        lazy = false,
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            require("gitsigns").setup({
                on_attach = function(bufnr)
                    require("mappings").gitsigns(bufnr)
                end,
            })
        end,
    },
    {
        "https://codeberg.org/andyg/leap.nvim",
        lazy = false,
        config = function()
            vim.keymap.set({ 'n', 'x', 'o' }, 's', '<Plug>(leap)')
            vim.keymap.set('n', 'S', '<Plug>(leap-from-window)')
        end,
    },
    {
        "szw/vim-maximizer",
        lazy = false,
        config = function()
            require("mappings").maximizer()
        end,
    },
    {
        "tpope/vim-commentary",
        lazy = false,
        config = function()
            vim.api.nvim_command("autocmd FileType toml setlocal commentstring=#\\ %s")
            vim.api.nvim_command("autocmd FileType http setlocal commentstring=#\\ %s")
            vim.api.nvim_command("autocmd FileType sql setlocal commentstring=--\\ %s")
        end,
    },
    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        ---@type snacks.Config
        opts = {
            bigfile = { enabled = true },
            dashboard = { enabled = true },
            explorer = { enabled = true },
            indent = { enabled = true },
            input = { enabled = true },
            notifier = {
                enabled = true,
                timeout = 3000,
            },
            picker = {
                enabled = true,
                sources = {
                    explorer = {
                        hidden = true,
                    },
                    grep = {
                        args = { "--hidden", "--glob", "!**/.git/*" }, -- .git meistens ausschließen
                    },
                }
            },
            quickfile = { enabled = true },
            scope = { enabled = true },
            scroll = { enabled = true },
            statuscolumn = { enabled = true },
            words = { enabled = true },
            styles = {
                notification = {
                    -- wo = { wrap = true } -- Wrap notifications
                }
            }
        },
        keys = {
            -- Top Pickers & Explorer
            { "<leader><space>", function() Snacks.picker.smart() end,                                   desc = "Smart Find Files" },
            { "<leader>,",       function() Snacks.picker.buffers() end,                                 desc = "Buffers" },
            { "<leader>/",       function() Snacks.picker.grep() end,                                    desc = "Grep" },
            { "<leader>:",       function() Snacks.picker.command_history() end,                         desc = "Command History" },
            { "<leader>n",       function() Snacks.picker.notifications() end,                           desc = "Notification History" },
            { "<leader>e",       function() Snacks.explorer() end,                                       desc = "File Explorer" },
            -- find
            { "<leader>fb",      function() Snacks.picker.buffers() end,                                 desc = "Buffers" },
            { "<leader>fc",      function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find Config File" },
            { "<leader>ff",      function() Snacks.picker.files() end,                                   desc = "Find Files" },
            { "<leader>fg",      function() Snacks.picker.git_files() end,                               desc = "Find Git Files" },
            { "<leader>fp",      function() Snacks.picker.projects() end,                                desc = "Projects" },
            { "<leader>fr",      function() Snacks.picker.recent() end,                                  desc = "Recent" },
            -- git
            { "<leader>gb",      function() Snacks.picker.git_branches() end,                            desc = "Git Branches" },
            { "<leader>gl",      function() Snacks.picker.git_log() end,                                 desc = "Git Log" },
            { "<leader>gL",      function() Snacks.picker.git_log_line() end,                            desc = "Git Log Line" },
            { "<leader>gg",      function() Snacks.picker.git_status() end,                              desc = "Git Status" },
            { "<leader>gS",      function() Snacks.picker.git_stash() end,                               desc = "Git Stash" },
            { "<leader>gd",      function() Snacks.picker.git_diff() end,                                desc = "Git Diff (Hunks)" },
            { "<leader>gf",      function() Snacks.picker.git_log_file() end,                            desc = "Git Log File" },
            -- gh
            { "<leader>gi",      function() Snacks.picker.gh_issue() end,                                desc = "GitHub Issues (open)" },
            { "<leader>gI",      function() Snacks.picker.gh_issue({ state = "all" }) end,               desc = "GitHub Issues (all)" },
            { "<leader>gp",      function() Snacks.picker.gh_pr() end,                                   desc = "GitHub Pull Requests (open)" },
            { "<leader>gP",      function() Snacks.picker.gh_pr({ state = "all" }) end,                  desc = "GitHub Pull Requests (all)" },
            -- Grep
            { "<leader>sb",      function() Snacks.picker.lines() end,                                   desc = "Buffer Lines" },
            { "<leader>sB",      function() Snacks.picker.grep_buffers() end,                            desc = "Grep Open Buffers" },
            { "<leader>sg",      function() Snacks.picker.grep() end,                                    desc = "Grep" },
            { "<leader>sw",      function() Snacks.picker.grep_word() end,                               desc = "Visual selection or word",   mode = { "n", "x" } },
            -- search
            { '<leader>s"',      function() Snacks.picker.registers() end,                               desc = "Registers" },
            { '<leader>s/',      function() Snacks.picker.search_history() end,                          desc = "Search History" },
            { "<leader>sa",      function() Snacks.picker.autocmds() end,                                desc = "Autocmds" },
            { "<leader>sb",      function() Snacks.picker.lines() end,                                   desc = "Buffer Lines" },
            { "<leader>sc",      function() Snacks.picker.command_history() end,                         desc = "Command History" },
            { "<leader>sC",      function() Snacks.picker.commands() end,                                desc = "Commands" },
            { "<leader>sd",      function() Snacks.picker.diagnostics() end,                             desc = "Diagnostics" },
            { "<leader>sD",      function() Snacks.picker.diagnostics_buffer() end,                      desc = "Buffer Diagnostics" },
            { "<leader>sh",      function() Snacks.picker.help() end,                                    desc = "Help Pages" },
            { "<leader>sH",      function() Snacks.picker.highlights() end,                              desc = "Highlights" },
            { "<leader>si",      function() Snacks.picker.icons() end,                                   desc = "Icons" },
            { "<leader>sj",      function() Snacks.picker.jumps() end,                                   desc = "Jumps" },
            { "<leader>sk",      function() Snacks.picker.keymaps() end,                                 desc = "Keymaps" },
            { "<leader>sl",      function() Snacks.picker.loclist() end,                                 desc = "Location List" },
            { "<leader>sm",      function() Snacks.picker.marks() end,                                   desc = "Marks" },
            { "<leader>sM",      function() Snacks.picker.man() end,                                     desc = "Man Pages" },
            { "<leader>sp",      function() Snacks.picker.lazy() end,                                    desc = "Search for Plugin Spec" },
            { "<leader>sq",      function() Snacks.picker.qflist() end,                                  desc = "Quickfix List" },
            { "<leader>sR",      function() Snacks.picker.resume() end,                                  desc = "Resume" },
            { "<leader>su",      function() Snacks.picker.undo() end,                                    desc = "Undo History" },
            { "<leader>uC",      function() Snacks.picker.colorschemes() end,                            desc = "Colorschemes" },
            -- LSP
            { "gd",              function() Snacks.picker.lsp_definitions() end,                         desc = "Goto Definition" },
            { "gD",              function() Snacks.picker.lsp_declarations() end,                        desc = "Goto Declaration" },
            { "gr",              function() Snacks.picker.lsp_references() end,                          nowait = true,                       desc = "References" },
            { "gI",              function() Snacks.picker.lsp_implementations() end,                     desc = "Goto Implementation" },
            { "gi",              function() Snacks.picker.lsp_implementations() end,                     desc = "Goto Implementation" },
            { "gy",              function() Snacks.picker.lsp_type_definitions() end,                    desc = "Goto T[y]pe Definition" },
            { "gai",             function() Snacks.picker.lsp_incoming_calls() end,                      desc = "C[a]lls Incoming" },
            { "gao",             function() Snacks.picker.lsp_outgoing_calls() end,                      desc = "C[a]lls Outgoing" },
            { "<leader>ss",      function() Snacks.picker.lsp_symbols() end,                             desc = "LSP Symbols" },
            { "<leader>sS",      function() Snacks.picker.lsp_workspace_symbols() end,                   desc = "LSP Workspace Symbols" },
            -- Other
            { "<leader>z",       function() Snacks.zen() end,                                            desc = "Toggle Zen Mode" },
            { "<leader>Z",       function() Snacks.zen.zoom() end,                                       desc = "Toggle Zoom" },
            { "<leader>.",       function() Snacks.scratch() end,                                        desc = "Toggle Scratch Buffer" },
            { "<leader>S",       function() Snacks.scratch.select() end,                                 desc = "Select Scratch Buffer" },
            { "<leader>n",       function() Snacks.notifier.show_history() end,                          desc = "Notification History" },
            { "<leader>bd",      function() Snacks.bufdelete() end,                                      desc = "Delete Buffer" },
            { "<leader>cR",      function() Snacks.rename.rename_file() end,                             desc = "Rename File" },
            { "<leader>gB",      function() Snacks.gitbrowse() end,                                      desc = "Git Browse",                 mode = { "n", "v" } },
            -- { "<leader>gg",      function() Snacks.lazygit() end,                                        desc = "Lazygit" },
            { "<leader>un",      function() Snacks.notifier.hide() end,                                  desc = "Dismiss All Notifications" },
            { "<c-/>",           function() Snacks.terminal() end,                                       desc = "Toggle Terminal" },
            { "<c-_>",           function() Snacks.terminal() end,                                       desc = "which_key_ignore" },
            { "]]",              function() Snacks.words.jump(vim.v.count1) end,                         desc = "Next Reference",             mode = { "n", "t" } },
            { "[[",              function() Snacks.words.jump(-vim.v.count1) end,                        desc = "Prev Reference",             mode = { "n", "t" } },
            {
                "<leader>N",
                desc = "Neovim News",
                function()
                    Snacks.win({
                        file = vim.api.nvim_get_runtime_file("doc/news.txt", false)[1],
                        width = 0.6,
                        height = 0.6,
                        wo = {
                            spell = false,
                            wrap = false,
                            signcolumn = "yes",
                            statuscolumn = " ",
                            conceallevel = 3,
                        },
                    })
                end,
            }
        },
        init = function()
            vim.api.nvim_create_autocmd("User", {
                pattern = "VeryLazy",
                callback = function()
                    -- Setup some globals for debugging (lazy-loaded)
                    _G.dd = function(...)
                        Snacks.debug.inspect(...)
                    end
                    _G.bt = function()
                        Snacks.debug.backtrace()
                    end

                    -- Override print to use snacks for `:=` command
                    if vim.fn.has("nvim-0.11") == 1 then
                        vim._print = function(_, ...)
                            dd(...)
                        end
                    else
                        vim.print = _G.dd
                    end

                    -- Create some toggle mappings
                    Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
                    Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
                    Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
                    Snacks.toggle.diagnostics():map("<leader>ud")
                    Snacks.toggle.line_number():map("<leader>ul")
                    Snacks.toggle.option("conceallevel",
                        { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 }):map("<leader>uc")
                    Snacks.toggle.treesitter():map("<leader>uT")
                    Snacks.toggle.option("background", { off = "light", on = "dark", name = "Dark Background" }):map(
                        "<leader>ub")
                    Snacks.toggle.inlay_hints():map("<leader>uh")
                    Snacks.toggle.indent():map("<leader>ug")
                    Snacks.toggle.dim():map("<leader>uD")
                end,
            })
        end,
    },

    -- {
    --     "nvim-telescope/telescope.nvim",
    --     branch = "0.1.x",
    --     lazy = false,
    --     dependencies = {
    --         "nvim-lua/popup.nvim",
    --         "nvim-lua/plenary.nvim",
    --         "nvim-telescope/telescope-ui-select.nvim",
    --     },
    --     config = function()
    --         require("config.telescope")
    --     end,
    -- },
    -- { 'nvim-telescope/telescope-ui-select.nvim' },
    -- { "nvim-telescope/telescope-fzy-native.nvim", lazy = false },
    -- { "nvim-telescope/telescope-dap.nvim" },

    {
        "itchyny/lightline.vim", -- Fancier statusline
        lazy = false,
        config = function()
            require("config.lightline")
        end,
    },
    {
        "lukas-reineke/indent-blankline.nvim", -- Add indentation guides even on blank lines
        config = function()
            require("config.indent-blankline")
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        dependencies = {
            "windwp/nvim-ts-autotag",
        },
        build = ":TSUpdate",
        config = function()
            require("mappings").treesitter()
        end,
    },
    { "nvim-treesitter/nvim-treesitter-context", lazy = false },
    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
        init = function()
            -- Disable entire built-in ftplugin mappings to avoid conflicts.
            -- See https://github.com/neovim/neovim/tree/master/runtime/ftplugin for built-in ftplugins.
            vim.g.no_plugin_maps = true

            -- Or, disable per filetype (add as you like)
            -- vim.g.no_python_maps = true
            -- vim.g.no_ruby_maps = true
            -- vim.g.no_rust_maps = true
            -- vim.g.no_go_maps = true
        end,
        config = function()
            -- put your config here
        end,
    },
    -- {
    --     "kyazdani42/nvim-tree.lua",
    --     requires = { "kyazdani42/nvim-web-devicons" },
    --     config = function()
    --         require("mappings").nvimtree()
    --         require("nvim-tree").setup({
    --             respect_buf_cwd = true,
    --             disable_netrw = false,
    --             diagnostics = {
    --                 enable = true,
    --             },
    --             update_cwd = false,
    --             update_focused_file = {
    --                 -- enables the feature
    --                 enable = true,
    --                 -- update the root directory of the tree to the one of the folder containing the file if the file is not under the current root directory
    --                 -- only relevant when `update_focused_file.enable` is true
    --                 update_cwd = false,
    --                 -- list of buffer names / filetypes that will not update the cwd if the file isn't found under the current root directory
    --                 -- only relevant when `update_focused_file.update_cwd` is true and `update_focused_file.enable` is true
    --                 ignore_list = {},
    --             },
    --         })
    --     end,
    -- },
    {
        "neovim/nvim-lspconfig",
        config = function()
            require("config.lsp")
        end,
    },
    { "rafamadriz/friendly-snippets" },
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-nvim-lua",
            "hrsh7th/cmp-emoji",
            "hrsh7th/cmp-nvim-lsp-signature-help",
            "onsails/lspkind-nvim",
        },
        config = function()
            require("config.nvim-cmp")
        end,
    },
    {
        "windwp/nvim-autopairs",
        config = function()
            require("config.nvim-autopairs")
        end,
    },
    {
        "folke/trouble.nvim",
        opts = {},
        cmd = "Trouble",
        keys = {
            {
                "<leader>xx",
                "<cmd>Trouble diagnostics toggle<cr>",
                desc = "Diagnostics (Trouble)",
            },
            {
                "<leader>xX",
                "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
                desc = "Buffer Diagnostics (Trouble)",
            },
            {
                "<leader>cs",
                "<cmd>Trouble symbols toggle focus=false<cr>",
                desc = "Symbols (Trouble)",
            },
            {
                "<leader>cl",
                "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
                desc = "LSP Definitions / references / ... (Trouble)",
            },
            {
                "<leader>xL",
                "<cmd>Trouble loclist toggle<cr>",
                desc = "Location List (Trouble)",
            },
            {
                "<leader>xQ",
                "<cmd>Trouble qflist toggle<cr>",
                desc = "Quickfix List (Trouble)",
            },
        },
    },
    {
        "sbdchd/neoformat",
        config = function()
            vim.api.nvim_command([[
                         augroup neoformatSave
                            autocmd BufWritePre *.html,*.lua Neoformat
                         augroup END
                    ]])
        end,
    },
    { "mfussenegger/nvim-dap" },
    { "theHamsta/nvim-dap-virtual-text" },
    {
        "rcarriga/nvim-dap-ui",
        dependencies = {
            "mfussenegger/nvim-dap",
            "nvim-neotest/nvim-nio",
        }
    },
    { "jbyuki/one-small-step-for-vimkind" },
    {
        "github/copilot.vim",
        config = function()
            require("mappings").copilot()
        end,
    },
    -- {
    --     "CopilotC-Nvim/CopilotChat.nvim",
    --     dependencies = {
    --         { "github/copilot.vim" },                       -- or zbirenbaum/copilot.lua
    --         { "nvim-lua/plenary.nvim", branch = "master" }, -- for curl, log and async functions
    --     },
    --     build = "make tiktoken",                            -- Only on MacOS or Linux
    --     opts = {
    --         -- See Configuration section for options
    --     },
    --     keys = {
    --         { "<leader>av", "<cmd>CopilotChatToggle<cr>",  desc = "CopilotChat - Toggle" },
    --         { "<leader>ae", "<cmd>CopilotChatExplain<cr>", desc = "CopilotChat - Explain code" },
    --         { "<leader>ae", "<cmd>CopilotChatExplain<cr>", mode = "x",                                          desc = "CopilotChat - Explain code" },
    --         { "<leader>at", "<cmd>CopilotChatTests<cr>",   desc = "CopilotChat - Generate tests" },
    --         { "<leader>ar", "<cmd>CopilotChatReview<cr>",  desc = "CopilotChat - Review code" },
    --         { "<leader>ar", "<cmd>CopilotChatReview<cr>",  mode = "x",                                          desc = "CopilotChat - Review code" },
    --         { "<leader>al", "<cmd>CopilotChatReset<cr>",   desc = "CopilotChat - Clear buffer and chat history" },
    --         -- { "<leader>aR", "<cmd>CopilotChatRefactor<cr>",      desc = "CopilotChat - Refactor code" },
    --         -- { "<leader>an", "<cmd>CopilotChatBetterNamings<cr>", desc = "CopilotChat - Better Naming" },
    --     }
    --     -- See Commands section for default commands if you want to lazy load on them
    -- },
    -- {
    --     "olimorris/codecompanion.nvim",
    --     opts = {},
    --     dependencies = {
    --         "nvim-lua/plenary.nvim",
    --     },
    -- },
    {
        "coder/claudecode.nvim",
        dependencies = { "folke/snacks.nvim" },
        opts = {
            terminal_cmd = "/Users/A1167272/.local/bin/claude",
        },
        config = true,
        keys = {
            { "<leader>a",  nil,                              desc = "AI/Claude Code" },
            { "<leader>ac", "<cmd>ClaudeCode<cr>",            desc = "Toggle Claude" },
            { "<leader>af", "<cmd>ClaudeCodeFocus<cr>",       desc = "Focus Claude" },
            { "<leader>ar", "<cmd>ClaudeCode --resume<cr>",   desc = "Resume Claude" },
            { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
            { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
            { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>",       desc = "Add current buffer" },
            { "<leader>as", "<cmd>ClaudeCodeSend<cr>",        mode = "v",                  desc = "Send to Claude" },
            {
                "<leader>as",
                "<cmd>ClaudeCodeTreeAdd<cr>",
                desc = "Add file",
                ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" },
            },
            -- Diff management
            { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
            { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>",   desc = "Deny diff" },
        },
    },
    { "hashivim/vim-terraform" },
    {
        "ray-x/go.nvim",
        dependencies = { -- optional packages
            "ray-x/guihua.lua",
            "neovim/nvim-lspconfig",
            "nvim-treesitter/nvim-treesitter",
        },
        ft = { "go", "gomod" },
        event = { "CmdlineEnter" },
        build = ':lua require("go.install").update_all_sync()',
        config = function()
            -- had to disable the following, as otherwise every go to definition to an external dependency
            -- showed an error once
            -- see https://github.com/ray-x/go.nvim/issues/434 for details
            -- require("go").setup()
            require("go").setup({
                -- default is gofumpt, but this changes to much to our codebase and is sometimes also annoying
                -- especially when dealing with long lines in an interface
                gofmt = "gopls",
                lsp_codelens = false,
                lsp_keymaps = false,
                lsp_inlay_hints = {
                    enable = false,
                },
            })
            require("config.go-nvim")
        end,
    },
    {
        "mrcjkb/rustaceanvim",
        version = "^6", -- Recommended
        lazy = false,   -- This plugin is already lazy
    },
    { "mfussenegger/nvim-jdtls" },

    -- Themes
    -- { "navarasu/onedark.nvim" },
    {
        "folke/tokyonight.nvim",
        config = function()
            require("tokyonight").setup({
                style = "moon",
                on_highlights = function(hl, c)
                    -- c ist die Farbpalette von Tokyonight
                    -- hl sind die Highlight-Groups

                    -- 1. Die gesamte geänderte Zeile (DiffChange) etwas sichtbarer machen
                    hl.DiffChange = { bg = "#2d3f76" }

                    -- 2. Der "Knaller" für Wort-Änderungen (DiffText)
                    -- Wir nutzen hier das Tokyonight-Gelb (c.yellow) oder Orange (c.orange)
                    -- mit schwarzem Text für maximalen Kontrast
                    hl.DiffText   = {
                        bg = c.yellow, -- Knalliges Gelb aus der Palette
                        fg = c.bg,     -- Dunkler Hintergrund als Textfarbe für Kontrast
                        bold = true    -- Fettgedruckt
                    }

                    -- 3. Optional: Add/Delete etwas deutlicher (falls gewünscht)
                    hl.DiffAdd    = { bg = "#2e3c2f", fg = c.green }
                    hl.DiffDelete = { bg = "#3f2d3d", fg = c.red }
                end,
            })

            -- Wichtig: Das Theme muss NACH dem setup() geladen werden
            vim.cmd [[colorscheme tokyonight-moon]]
            vim.g.tokyonight_style = "night"
            vim.cmd([[colorscheme tokyonight]])
        end,
    },
    {
        'MeanderingProgrammer/render-markdown.nvim',
        ft = { "markdown", "codecompanion" },
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.nvim' }, -- if you use the mini.nvim suite
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' }, -- if you use standalone mini plugins
        dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
        ---@module 'render-markdown'
        ---@type render.md.UserConfig
        opts = {},
    },
    { "b0o/schemastore.nvim" },
}
