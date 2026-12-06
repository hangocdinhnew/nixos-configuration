{ config, pkgs, inputs, ... }:

{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;

    clipboard.register = "unnamedplus";

    dependencies = {
      fzf.enable = true;
    };

    globals = {
      mapleader = " ";
      maplocalleader = " ";

      have_nerd_font = false;
    };

    opts = {
      expandtab = true;
      tabstop = 4;
      shiftwidth = 4;
      softtabstop = 4;

      number = true;
      relativenumber = true;

      mouse = "a";
      showmode = false;

      breakindent = true;
      undofile = true;

      ignorecase = true;
      smartcase = true;

      signcolumn = "yes";

      updatetime = 250;
      timeoutlen = 300;

      splitright = true;
      splitbelow = true;

      list = true;
      listchars = {
        tab = "» ";
        trail = "·";
        nbsp = "␣";
      };

      inccommand = "split";
      scrolloff = 10;

      confirm = true;
    };

    keymaps = [
      {
        key = "<leader><space>";
        mode = "n";
        action.__raw = ''
          function()
            require("telescope.builtin").find_files()
          end
        '';
        options.desc = "Find files";
      }
      {
        key = "<leader>,";
        mode = "n";
        action.__raw = ''
          function()
            require("telescope.builtin").buffers()
          end
        '';
        options.desc = "Switch buffers";
      }
      {
        key = "<leader>gp";
        mode = "n";
        action.__raw = ''
          function()
            require("telescope.builtin").live_grep()
          end
        '';
        options.desc = "Grep project";
      }
      {
        key = "<leader>gs";
        mode = "n";
        action.__raw = ''
          function()
            require("telescope.builtin").treesitter()
          end
        '';
        options.desc = "Grep Treesitter symbols";
      }
      {
        key = "<leader>sj";
        mode = "n";
        action = "<cmd>split<CR>";
        options.desc = "Split horizontally right";
      }
      {
        key = "<leader>sl";
        mode = "n";
        action = "<cmd>vsplit<CR>";
        options.desc = "Split vertically up";
      }

      {
        key = "<Esc>";
        mode = "n";
        action = "<cmd>nohlsearch<CR>";
      }
      {
        key = "<C-h>";
        mode = "n";
        action = "<C-w>h";
        options.desc = "Go to left window";
      }
      {
        key = "<C-j>";
        mode = "n";
        action = "<C-w>j";
        options.desc = "Go to lower window";
      }
      {
        key = "<C-k>";
        mode = "n";
        action = "<C-w>k";
        options.desc = "Go to upper window";
      }
      {
        key = "<C-l>";
        mode = "n";
        action = "<C-w>l";
        options.desc = "Go to right window";
      }
    ];

    extraConfigLua = ''
      vim.diagnostic.config {
        update_in_insert = false,
        severity_sort = true,
        float = { border = 'rounded', source = 'if_many' },
        underline = { severity = { min = vim.diagnostic.severity.WARN } },

        virtual_text = true,
        virtual_lines = false,

        jump = {
          on_jump = function(_, bufnr)
            vim.diagnostic.open_float {
              bufnr = bufnr,
              scope = 'cursor',
              focus = false,
            }
          end,
        },
      }
    '';

    colorschemes.gruvbox.enable = true;

    plugins = {
      nui.enable = true;
      notify.enable = true;
      mini-pairs.enable = true;
      web-devicons.enable = true;
      todo-comments.enable = true;
      gitsigns.enable = true;

      noice = {
        enable = true;

        settings = {
          cmdline.view = "cmdline_popup";

          views.cmdline_popup = {
            position = {
              row = 2;
              col = "50%";
            };

            size = {
              width = 60;
              height = "auto";
            };
          };
        };
      };

      lualine = {
        enable = true;
      };

      blink-cmp = {
        enable = true;

        settings = {
          keymap = {
            preset = "super-tab";
          };
        };
      };

      conform-nvim = {
        enable = true;
      };

      telescope = {
        enable = true;

        extensions.fzf-native.enable = true;

        settings = {
          defaults = {
            vimgrep_arguments = [
              "rg"
              "--color=never"
              "--no-heading"
              "--with-filename"
              "--line-number"
              "--column"
              "--smart-case"
            ];
          };

          pickers = {
            find_files = {
              find_command = [
                "rg"
                "--files"
                "--hidden"
                "--glob"
                "!**/.git/*"
              ];
            };
          };
        };
      };

      which-key = {
        enable = true;
      };

      treesitter = {
        enable = true;

        grammarPackages = with config.programs.nixvim.plugins.treesitter.package.builtGrammars; [
          bash
          fish
          lua
          nix
          python
          c
          cpp
        ];

        settings = {
          highlight.enable = true;
          indent.enable = true;
        };
      };
    };
  };
}
