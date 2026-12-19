return {
    {
        'nvim-telescope/telescope.nvim', version = 'v0.2.1',
        dependencies = {
            'nvim-lua/plenary.nvim',
            -- optional but recommended
            { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
        },
        keys = {
            { '<leader>ff', function() require('telescope.builtin').find_files() end, desc = 'Find files' },
            { '<leader>fg', function() require('telescope.builtin').live_grep() end, desc = 'Live grep' },
            { '<leader>fb', function() require('telescope.builtin').buffers() end, desc = 'Buffers' },
            { '<leader>fh', function() require('telescope.builtin').help_tags() end, desc = 'Help tags' },
        },
        opts = {
            defualt = {
                mappings = {
                    i = {
                        ["<C-h>"] = "which_key",
                    }
                }
            },
            pickers = {},
            extensions = {
                fzf = {
                    fuzzy = true,
                    override_generic_sorter = true,
                    override_file_sorter = true,
                    case_mode = 'smart_case',
                }
            }
        },
        config = function (_, opts)
            require('telescope').setup(opts)
            pcall(require('telescope').load_extension, 'fzf')
        end
    }
}
