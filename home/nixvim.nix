{ pkgs, inputs, ... }:
{
  programs.nixvim = {
    enable = true;
    nixpkgs.source = inputs.nixpkgs;

    extraPackages = with pkgs; [
      ripgrep
      nixfmt
    ];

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
        };
      };

      conform-nvim = {
        enable = true;
        settings = {
          format_on_save.lsp_fallback = true;
          formatters_by_ft = {
            nix = [ "nixfmt" ];
          };
        };
      };

      treesitter = {
        enable = true;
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
        keymaps = {
          "<leader>f" = "find_files";
          "<leader>/" = "live_grep";
          "<leader>b" = "buffers";
          "<leader>r" = "oldfiles";
          "<leader>R" = "git_bcommits";
        };
      };

      gitsigns.enable = true;
      vim-surround.enable = true;
      repeat.enable = true;
    };

    keymaps = [
      {
        mode = "n";
        key = "<leader>e";
        action = "<cmd>Yazi<cr>";
      }
    ];
  };
}
