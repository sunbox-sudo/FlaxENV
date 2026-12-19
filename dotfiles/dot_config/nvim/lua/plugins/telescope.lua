return {
    {
        'nvim-telescope/telescope.nvim',
        version = 'v0.2.1',
        dependencies = {
            'nvim-lua/plenary.nvim',
            'folke/trouble.nvim',
            -- optional but recommended
            { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
        },
        keys = {
            -- Files and text
            { '<leader>ff', function() require('telescope.builtin').find_files() end, desc = 'Find files' },
            { '<leader>fg', function() require('telescope.builtin').live_grep() end, desc = 'Live grep (search text in project, needs ripgrep)' },
            { '<leader>fb', function() require('telescope.builtin').buffers() end, desc = 'Open buffers' },
            { '<leader>fo', function() require('telescope.builtin').oldfiles() end, desc = 'Recently opened files' },
            { '<leader>fz', function() require('telescope.builtin').current_buffer_fuzzy_find() end, desc = 'Fuzzy search in current file' },

            -- Utilities
            { '<leader>fr', function() require('telescope.builtin').resume() end, desc = 'Resume last Telescope search' },
            { '<leader>fh', function() require('telescope.builtin').help_tags() end, desc = 'Search Neovim help' },
            { '<leader>fk', function() require('telescope.builtin').keymaps() end, desc = 'Search your keymaps' },

            -- Code navigation (needs an LSP attached)
            { '<leader>fd', function() require('telescope.builtin').diagnostics() end, desc = 'Errors and warnings' },
            { '<leader>gr', function() require('telescope.builtin').lsp_references() end, desc = 'LSP: references' },
            { '<leader>gd', function() require('telescope.builtin').lsp_definitions() end, desc = 'LSP: go to definition' },

            -- Git
            { '<leader>gs', function() require('telescope.builtin').git_status() end, desc = 'Git: changed files' },
            { '<leader>gc', function() require('telescope.builtin').git_commits() end, desc = 'Git: commit history' },
        },
        opts = function()
            local open_with_trouble = require('trouble.sources.telescope').open

            return {
                defaults = {
                    mappings = {
                        i = {
                            ['<C-h>'] = 'which_key',
                            ['<C-t>'] = open_with_trouble,
                        },
                        n = {
                            ['<C-t>'] = open_with_trouble,
                        },
                    },
                },
                pickers = {},
                extensions = {
                    fzf = {
                        fuzzy = true,
                        override_generic_sorter = true,
                        override_file_sorter = true,
                        case_mode = 'smart_case',
                    },
                },
            }
        end,
        config = function(_, opts)
            require('telescope').setup(opts)
            pcall(require('telescope').load_extension, 'fzf')
        end,
    },
}
