{ inputs, pkgs, ... }:
{
  imports = [
    inputs.nixvim.homeModules.default
    ./ghostty.nix
    ./nixvim.nix
    ./omniwm.nix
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
  programs.yazi.enable = true;
}
