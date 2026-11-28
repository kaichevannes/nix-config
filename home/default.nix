{ inputs, ... }:
{
  imports = [
    inputs.nixvim.homeModules.default
    inputs.omniwm.homeManagerModules.default
    ./nixvim.nix
  ];

  home.username = "kaichevannes";
  home.homeDirectory = "/Users/kaichevannes";
  home.stateVersion = "26.11";

  programs.eza = {
    enable = true;
  };
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    defaultKeymap = "viins";
    shellAliases = {
      vim = "nvim";
      ls = "eza";
    };
    initContent = ''
      # Vi Keymap
      export KEYTIMEOUT=1
      bindkey -M viins '^E' end-of-line
      bindkey -M viins '^U' backward-kill-line

      autoload -Uz add-zsh-hook

      function set-cursor-shape() {
        case $KEYMAP in
          vicmd) print -n '\e[2 q' ;;  # block in normal mode
          *)     print -n '\e[6 q' ;;  # beam in insert mode
        esac
      }
      function reset-cursor-shape() { print -n '\e[6 q' }

      add-zle-hook-widget zle-keymap-select set-cursor-shape
      add-zle-hook-widget zle-line-init     set-cursor-shape
      add-zsh-hook preexec reset-cursor-shape

      # Transient Prompt
      eval "$(starship init zsh)"

      FULL_PROMPT="$PROMPT"
      FULL_RPROMPT="$RPROMPT"
      TRANSIENT_PROMPT="''${PROMPT// prompt / prompt --profile transient }"

      autoload -Uz add-zle-hook-widget

      function set-transient-prompt() {
        PROMPT="$TRANSIENT_PROMPT"
        RPROMPT=""
        zle .reset-prompt
      }

      function restore-full-prompt() {
        PROMPT="$FULL_PROMPT"
        RPROMPT="$FULL_RPROMPT"
        zle .reset-prompt
      }

      add-zle-hook-widget zle-line-finish set-transient-prompt
      add-zle-hook-widget zle-line-init restore-full-prompt

      TRAPINT() {
        set-transient-prompt
        return $(( 128 + $1 ))
      }
    '';
  };
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      profiles = {
        transient = "$character";
        rtransient = "";
      };
      character = {
        success_symbol = "[>](green)";
        error_symbol = "[>](red)";
        vimcmd_symbol = "[<](green)";
        vimcmd_replace_one_symbol = "[<](purple)";
        vimcmd_replace_symbol = "[<](purple)";
        vimcmd_visual_symbol = "[<](yellow)";
      };
      directory.style = "blue";
      git_branch.disabled = true;
      git_status = {
        style = "red";
        ahead = ">";
        behind = "<";
        deleted = "x";
      };
      status.symbol = "[x](red) ";
      cmd_duration = {
        format = "[$duration]($style)";
        style = "yellow";
      };
      fill.symbol = " ";
      format = "$all$fill$cmd_duration$status$line_break$character";
    };
  };
  programs.fzf.enable = true;
  programs.git = {
    enable = true;
    settings.user = {
      name = "Kai Chevannes";
      email = "kai@chevannes.me";
    };
  };
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      syntax-theme = "none";
      navigate = true;
      side-by-side = 80;
      plus-style = "green";
      plus-emph-style = "brightgreen";
      minus-style = "red";
      minus-emph-style = "brightred";
      file-style = "bold";
      file-decoration-style = "underline";
      file-modified-label = "~";
      hunk-header-style = "bold";
      hunk-header-decoration-style = "none";
    };
  };
  programs.yazi.enable = true;
  programs.ghostty = {
    enable = true;
    package = null;
    settings = {
      theme = "Sleepy Hollow";
      font-family = "DankMono Nerd Font";
      font-size = 28;
      background-opacity = 0.95;
      background-blur = true;
      confirm-close-surface = false;
    };
  };
  programs.omniwm = {
    enable = true;
    settings = {
      gaps.size = 8;
      borders.enabled = false;
      workspaceBar.enabled = false;
    };
  };

  home.file.".ssh/known_hosts".text = ''
    github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl
  '';
}
