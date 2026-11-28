{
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
      keybind = [
        "ctrl+t=new_tab"
      ];
    };
  };
}
