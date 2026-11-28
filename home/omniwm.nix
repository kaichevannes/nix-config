{ inputs, ... }:
let
  omniwmLib = inputs.omniwm.lib;
in
{
  imports = [ inputs.omniwm.homeManagerModules.default ];

  programs.omniwm = {
    enable = true;
    settings = {
      gaps.size = 8;
      borders.enabled = false;
      workspaceBar.enabled = false;
    };
  };
}
