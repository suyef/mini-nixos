{
  lib,
  pkgs,
  ...
}:

{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    performance = {
      byteCompileLua = {
        enable = true;
        nvimRuntime = true;
        plugins = true;
      };
    };

    globals = {
      mapleader = " ";
      maplocalleader = " ";
    };

    opts = {
      number = true;
      relativenumber = true;
      signcolumn = "yes";
      cursorline = true;
      termguicolors = true;

      expandtab = true;
      shiftwidth = 2;
      tabstop = 2;
      smartindent = true;
      wrap = false;

      ignorecase = true;
      smartcase = true;
      incsearch = true;

      splitbelow = true;
      splitright = true;
      scrolloff = 6;
      updatetime = 300;
      timeoutlen = 350;

      swapfile = false;
      undofile = true;
      clipboard = "unnamedplus";
    };

    extraPackages = with pkgs; [
      nixfmt
      ruff
      stylua
      ripgrep
      fd
    ];

    plugins = {
      treesitter = {
        enable = true;
        grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
          bash
          c
          cpp
          diff
          dockerfile
          gitcommit
          json
          lua
          markdown
          markdown_inline
          nix
          python
          rust
          toml
          tsx
          typescript
          vim
          vimdoc
          yaml
        ];
        settings = {
          highlight.enable = true;
          indent.enable = true;
        };
      };

      lsp = {
        enable = true;
        keymaps = {
          silent = true;
          diagnostic = {
            "[d" = "goto_prev";
            "]d" = "goto_next";
            "<leader>e" = "open_float";
          };
          lspBuf = {
            gd = "definition";
            gD = "declaration";
            gr = "references";
            gi = "implementation";
            gt = "type_definition";
            K = "hover";
            "<leader>rn" = "rename";
            "<leader>ca" = "code_action";
          };
        };

        servers = {
          nixd = {
            enable = true;
            settings.formatting.command = [ "nixfmt" ];
          };
          basedpyright.enable = true;
          ruff.enable = true;
          lua_ls.enable = true;
          bashls.enable = true;
          ts_ls.enable = true;
          clangd.enable = true;
          rust_analyzer = {
            enable = true;
            installCargo = false;
            installRustc = false;
          };
        };
      };

      blink-cmp = {
        enable = true;
        setupLspCapabilities = true;
        settings = {
          keymap = {
            preset = "default";
            "<CR>" = [
              "accept"
              "fallback"
            ];
            "<C-space>" = [
              "show"
              "show_documentation"
              "hide_documentation"
            ];
            "<C-e>" = [ "hide" ];
          };
          appearance = {
            nerd_font_variant = "mono";
          };
          completion = {
            documentation = {
              auto_show = true;
              auto_show_delay_ms = 250;
            };
          };
          sources = {
            default = [
              "lsp"
              "path"
              "snippets"
              "buffer"
            ];
          };
        };
      };

      codecompanion = {
        enable = true;
        settings = {
          strategies = {
            chat.adapter = "anthropic";
            inline.adapter = "anthropic";
            agent.adapter = "anthropic";
          };
          adapters = {
            http = {
              anthropic = lib.nixvim.mkRaw ''
                function()
                  return require("codecompanion.adapters").extend("anthropic", {
                    env = {
                      api_key = "ANTHROPIC_API_KEY",
                    },
                  })
                end
              '';
              openai = lib.nixvim.mkRaw ''
                function()
                  return require("codecompanion.adapters").extend("openai", {
                    env = {
                      api_key = "OPENAI_API_KEY",
                    },
                  })
                end
              '';
              gemini = lib.nixvim.mkRaw ''
                function()
                  return require("codecompanion.adapters").extend("gemini", {
                    env = {
                      api_key = "GEMINI_API_KEY",
                    },
                  })
                end
              '';
            };
          };
        };
      };

      fzf-lua = {
        enable = true;
        keymaps = {
          "<leader>ff" = {
            action = "files";
            options.desc = "Find files";
          };
          "<leader>fg" = {
            action = "live_grep";
            options.desc = "Live grep";
          };
          "<leader>fb" = {
            action = "buffers";
            options.desc = "Buffers";
          };
          "<leader>fh" = {
            action = "help_tags";
            options.desc = "Help tags";
          };
          "<leader>fd" = {
            action = "diagnostics_document";
            options.desc = "Document diagnostics";
          };
        };
      };

      oil = {
        enable = true;
        settings = {
          default_file_explorer = true;
          skip_confirm_for_simple_edits = true;
          view_options.show_hidden = true;
        };
      };

      conform-nvim = {
        enable = true;
        settings = {
          format_on_save = {
            timeout_ms = 500;
            lsp_format = "fallback";
          };
          formatters_by_ft = {
            nix = [ "nixfmt" ];
            python = [ "ruff_format" ];
            lua = [ "stylua" ];
          };
        };
      };

      gitsigns = {
        enable = true;
        settings.current_line_blame = false;
      };

      mini = {
        enable = true;
        modules = {
          icons = { };
          pairs = { };
          surround = { };
          statusline = { };
        };
      };

      which-key = {
        enable = true;
        settings.spec = [
          {
            __unkeyed-1 = "<leader>a";
            group = "AI";
          }
          {
            __unkeyed-1 = "<leader>f";
            group = "Find";
          }
        ];
      };
    };

    keymaps = [
      {
        mode = "n";
        key = "-";
        action = "<cmd>Oil<cr>";
        options = {
          desc = "Open parent directory (Oil)";
          silent = true;
        };
      }
      {
        mode = [
          "n"
          "v"
        ];
        key = "<leader>ac";
        action = "<cmd>CodeCompanionChat Toggle<cr>";
        options = {
          desc = "Toggle AI Chat";
          silent = true;
        };
      }
      {
        mode = [
          "n"
          "v"
        ];
        key = "<leader>ai";
        action = "<cmd>CodeCompanion<cr>";
        options = {
          desc = "Inline AI Edit";
          silent = true;
        };
      }
      {
        mode = [
          "n"
          "v"
        ];
        key = "<leader>aa";
        action = "<cmd>CodeCompanionActions<cr>";
        options = {
          desc = "AI Actions Menu";
          silent = true;
        };
      }
      {
        mode = "n";
        key = "<Esc>";
        action = "<cmd>nohlsearch<cr>";
        options.silent = true;
      }
      {
        mode = "n";
        key = "<leader>w";
        action = "<cmd>write<cr>";
        options = {
          desc = "Save file";
          silent = true;
        };
      }
      {
        mode = "n";
        key = "<leader>q";
        action = "<cmd>quit<cr>";
        options = {
          desc = "Quit window";
          silent = true;
        };
      }
    ];
  };
}
