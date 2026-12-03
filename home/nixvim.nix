{ pkgs, inputs, ... }:
{
  programs.nixvim = {
    enable = true;
    nixpkgs.source = inputs.nixpkgs;

    extraPackages = with pkgs; [
      ripgrep
      fd
      nixfmt
      tofu-ls
      opentofu
    ];

    filetype.extension = {
      tofu = "opentofu";
      tfvars = "opentofu-vars";
    };

    defaultEditor = true;

    globals.mapleader = " ";

    opts = {
      number = true;
      relativenumber = true;
      expandtab = true;
      shiftwidth = 2;
      tabstop = 2;
      undofile = true;
      scrolloff = 8;
      ignorecase = true;
      smartcase = true;
      smartindent = true;
      autoindent = true;
      signcolumn = "yes";
      updatetime = 250;
      termguicolors = true;
    };

    colorschemes.gruvbox-material = {
      enable = true;
      settings = {
        foreground = "mix";
        background = "hard";
        transparent_background = 1;
      };
    };

    plugins = {
      lsp = {
        enable = true;
        servers = {
          nixd.enable = true;
          tofu_ls.enable = true;
        };
        keymaps = {
          lspBuf = {
            "gd" = "definition";
            "gr" = "references";
            "K" = "hover";
            "<leader>ca" = "code_action";
            "<leader>s" = "rename";
          };
          diagnostic = {
            "[d" = "goto_prev";
            "]d" = "goto_next";
            "<leader>d" = "open_float";
          };
        };
      };

      blink-cmp = {
        enable = true;
        settings.keymap.preset = "default";
      };

      conform-nvim = {
        enable = true;
        settings = {
          format_on_save.lsp_fallback = true;
          formatters_by_ft = {
            nix = [ "nixfmt" ];
            opentofu = [ "tofu_fmt" ];
            opentofu-vars = [ "tofu_fmt" ];
          };
          formatters.tofu_fmt = {
            command = "tofu";
            args = [
              "fmt"
              "-"
            ];
          };
        };
      };

      treesitter = {
        enable = true;
        languageRegister = {
          terraform = [ "opentofu" ];
          hcl = [ "opentofu-vars" ];
        };
        settings = {
          highlight.enable = true;
          indent.enable = true;
        };
      };

      treesitter-context = {
        enable = true;
        settings = {
          max_lines = 4;
          multiline_threshold = 1;
        };
      };

      telescope = {
        enable = true;
        extensions.fzf-native.enable = true;
        settings = {
          defaults = {
            file_ignore_patterns = [ "^%.git/" ];
          };
          pickers = {
            find_files = {
              hidden = true;
            };
          };
        };
        keymaps = {
          "<leader>f" = "find_files";
          "<leader>/" = "live_grep";
          "<leader>b" = "buffers";
          "<leader>r" = "oldfiles";
          "<leader>R" = "git_bcommits";
          "<leader>D" = "diagnostics";
          "<leader>?" = "keymaps";
        };
      };

      gitsigns.enable = true;
      vim-surround.enable = true;
      repeat.enable = true;
    };

    keymaps = [
      {
        mode = "n";
        key = "<leader>F";
        action.__raw = ''
          function()
            require("telescope.builtin").find_files({
              hidden = true,
              no_ignore = true,
            })
          end
        '';
      }
      {
        mode = [
          "n"
          "v"
        ];
        key = "<leader>y";
        action = ''"+y'';
      }
      {
        mode = [
          "n"
          "v"
        ];
        key = "<leader>Y";
        action = ''"+Y'';
      }
      {
        mode = [
          "n"
          "v"
        ];
        key = "<leader>p";
        action = ''"+p'';
      }
      {
        mode = [
          "n"
          "v"
        ];
        key = "<leader>P";
        action = ''"+P'';
      }
      {
        mode = "n";
        key = "<Esc>";
        action = "<cmd>nohlsearch<cr>";
        options.desc = "Clear search highlights";
      }
    ];
  };
}
