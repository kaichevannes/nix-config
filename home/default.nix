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

  programs.zsh.enable = true;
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
