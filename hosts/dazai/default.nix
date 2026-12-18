{ inputs, ... }:
{
  system.primaryUser = "kaichevannes";

  users.users.kaichevannes = {
    home = "/Users/kaichevannes";
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  networking = {
    computerName = "dazai";
    hostName = "dazai";
    localHostName = "dazai";
  };

  homebrew = {
    enable = true;
    onActivation = {
      cleanup = "zap";
    };
    casks = [
      "ableton-live-suite"
      "claude"
      "fabfilter-pro-c"
      "fabfilter-pro-l"
      "fabfilter-pro-mb"
      "fabfilter-pro-q"
      "fabfilter-pro-r"
      "fabfilter-saturn"
      "ghostty"
    ];
  };

  system.keyboard = {
    enableKeyMapping = true;
    remapCapsLockToEscape = true;
  };

  security.pam.services.sudo_local.touchIdAuth = true;

  system.stateVersion = 7;

  system.defaults.dock = {
    autohide = true;
  };

  imports = [
    inputs.nix-secure-enclave-key.darwinModules.default
  ];
  programs.nix-secure-enclave-key = {
    enable = true;
    identities = {
      git-signing = {
        keyFile = "~/.ssh/id_enclave_key";
        label = "nix-secure-enclave-key";
        protection = "none";
        autoEnsure = true;
        github = {
          autoAdd = true;
          type = "both";
        };
      };
    };
    signingIdentity = "git-signing";
    signByDefault = true;
  };
}
