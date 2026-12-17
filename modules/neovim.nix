{
  config,
  pkgs,
  inputs,
  ...
}:

let
  treesitter-jai-grammar = pkgs.tree-sitter.buildGrammar {
    language = "jai";
    version = "0.0.1";
    src = pkgs.fetchFromGitHub {
      owner = "constantitus";
      repo = "tree-sitter-jai";
      rev = "3f8ee754d6531a1672d9e36cd54e81580fcec02c";
      hash = "sha256-rs9m0gLF73sHDnG32kx+FiMZ1E6wi39IuXTYr/SBOJU=";
    };
    meta.homepage = "https://github.com/NickTsaizer/jai-slop-sitter";
  };
in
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
      number = true;
      relativenumber = true;

      mouse = "a";
      showmode = false;

      breakindent = true;
      undofile = true;

      expandtab = true;
      shiftwidth = 2;
      tabstop = 2;
      smartindent = true;
      shiftround = true;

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
            require("telescope.builtin").buffers({
              sort_mru = true,
              sort_lastused = true,
              ignore_current_buffer = true
            })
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
            require("telescope.builtin").lsp_document_symbols()
          end
        '';
        options.desc = "Grep LSP document symbols";
      }
      {
        key = "<leader>gS";
        mode = "n";
        action.__raw = ''
          function()
            require("telescope.builtin").lsp_workspace_symbols()
          end
        '';
        options.desc = "Grep LSP workspace symbols";
      }
      {
        key = "<leader>gd";
        mode = "n";
        action.__raw = ''
          function()
            require("telescope.builtin").diagnostics()
          end
        '';
        options.desc = "Grep LSP diagnostics";
      }
      {
        key = "<leader>gt";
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
        options.desc = "Split window horizontally";
      }
      {
        key = "<leader>sl";
        mode = "n";
        action = "<cmd>vsplit<CR>";
        options.desc = "Split window vertically";
      }
      {
        key = "<leader>gg";
        mode = "n";
        action = "<cmd>LazyGit<CR>";
        options.desc = "Open lazygit";
      }
      {
        key = "<leader>ca";
        mode = "n";
        action.__raw = ''
          function()
            vim.lsp.buf.code_action()
          end
        '';
        options.desc = "Open code actions";
      }
      {
        key = "<leader>rn";
        mode = "n";
        action.__raw = ''
          function()
            vim.lsp.buf.rename()
          end
        '';
        options.desc = "Rename symbol";
      }
      {
        key = "<leader>ff";
        mode = "n";
        action.__raw = ''
          function()
            require("telescope.builtin").find_files()
          end
        '';
        options.desc = "Find files in workspace";
      }
      {
        key = "<leader>fg";
        mode = "n";
        action.__raw = ''
          function()
            require("telescope.builtin").git_files()
          end
        '';
        options.desc = "Find files in git";
      }
      {
        key = "<leader>fr";
        mode = "n";
        action.__raw = ''
          function()
            require("telescope.builtin").oldfiles()
          end
        '';
        options.desc = "Find files in git";
      }
      {
        key = "<leader>fh";
        mode = "n";
        action.__raw = ''
          function()
            require("telescope.builtin").help_tags()
          end
        '';
        options.desc = "Search help";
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
      {
        key = "<S-Tab>";
        mode = "i";
        action = "<C-f>";
        options.desc = "Go to right window";
      }
      {
        key = "gd";
        mode = "n";
        action.__raw = ''
          function()
            require("telescope.builtin").lsp_definitions()
          end
        '';
        options.desc = "Go to definition";
      }
      {
        key = "gD";
        mode = "n";
        action.__raw = ''
          function()
            vim.lsp.buf.declaration()
          end
        '';
        options.desc = "Go to declaration";
      }
      {
        key = "gr";
        mode = "n";
        action.__raw = ''
          function()
            require("telescope.builtin").lsp_references()
          end
        '';
        options.desc = "Go to references";
      }
      {
        key = "gi";
        mode = "n";
        action.__raw = ''
          function()
            require("telescope.builtin").lsp_implementations()
          end
        '';
        options.desc = "Go to implementation";
      }
      {
        key = "gt";
        mode = "n";
        action.__raw = ''
          function()
            require("telescope.builtin").lsp_type_definitions()
          end
        '';
        options.desc = "Go to type definition";
      }
    ];

    extraPlugins = [ treesitter-jai-grammar ];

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

      vim.api.nvim_create_autocmd("LspAttach", {
          callback = function(ev)
              local client = vim.lsp.get_client_by_id(ev.data.client_id)

              if client and client.name == "racket_langserver" then
                  vim.keymap.set("n", "K", vim.lsp.buf.hover, {
                      buffer = ev.buf,
                      desc = "LSP Hover"
                  })
              end
          end,
      })

      vim.filetype.add({
        extension = {
          jai = "jai",
        },
      })
    '';

    colorschemes.gruvbox.enable = true;

    plugins = {
      nui.enable = true;
      notify.enable = true;
      mini-pairs.enable = true;
      web-devicons.enable = true;
      todo-comments.enable = true;
      gitsigns.enable = true;
      lazygit.enable = true;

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

        settings = {
          formatters_by_ft = {
            nix = [ "nixfmt" ];

            bash = [ "shfmt" ];
            sh = [ "shfmt" ];

            c = [ "clang_format" ];
            cpp = [ "clang_format" ];

            jai = [ "jaifmt" ];
          };

          format_on_save = {
            timeout_ms = 500;
            lsp_format = "fallback";
          };

          notify_on_error = true;
          notify_no_formatters = false;
        };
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
          rust
          cmake
          meson
          racket
          treesitter-jai-grammar
        ];

        languageRegister.jai = "jai";

        settings = {
          highlight.enable = true;
          folds.enable = true;
          indent.enable = true;
        };
      };

      treesitter-textobjects = {
        enable = true;
      };

      lspconfig = {
        enable = true;
      };
    };

    lsp = {
      servers = {
        nixd.enable = true;
        lua_ls.enable = true;
        clangd.enable = true;
        pyright.enable = true;
        rust-analyzer.enable = true;
        neocmake.enable = true;
        racket_langserver.enable = true;

        zigscient = {
          enable = true;
          config = {
            cmd = [
              "${pkgs.zigscient.outPath}/bin/zigscient"
            ];

            filetypes = [
              "zig"
            ];

            root_markers = [
              "build.zig"
              "main.zig"
            ];
          };
        };

        jailsp = {
          enable = true;
          config = {
            cmd = [
              "jailsp"
            ];

            filetypes = [
              "jai"
            ];

            root_markers = [
              "first.jai"
              "build.jai"
            ];
          };
        };
      };
    };
  };
}
