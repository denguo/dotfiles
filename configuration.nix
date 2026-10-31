{ ... }:

{
  # Determinate already manages the Nix daemon, so nix-darwin shouldn't.
  nix.enable = false;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "aarch64-darwin"; # use x86_64-darwin for Intel CPU

  system.primaryUser = "dennisguo";
  users.users.dennisguo = {
    home = "/Users/dennisguo";
  };
  system.stateVersion = 6;
  system.defaults = {
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      KeyRepeat = 2;          # fast key repeat
      InitialKeyRepeat = 15;  # short delay before repeat
      _HIHideMenuBar = true;  # auto-hide the menu bar
      AppleShowAllExtensions = true;
    };
    dock.autohide = true;
    finder.FXPreferredViewStyle = "Nlsv";  # list view by default
    finder.CreateDesktop = false;          # clean desktop
    trackpad.Clicking = true;              # tap to click
  };
  launchd.user.agents.right-command-to-herdr-prefix = {
    command = ''
      /usr/bin/hidutil property --set '{"UserKeyMapping":[{"HIDKeyboardModifierMappingSrc":0x7000000E7,"HIDKeyboardModifierMappingDst":0x700000045}]}'
    '';
    serviceConfig = {
      RunAtLoad = true;
      StandardOutPath = "/tmp/right-command-to-herdr-prefix.log";
      StandardErrorPath = "/tmp/right-command-to-herdr-prefix.log";
    };
  };
  nix-homebrew = {
    enable = true;
    user = "dennisguo";
  };
  homebrew = {
    enable = true;
    onActivation.cleanup = "zap";
    onActivation.autoUpdate = true;
    onActivation.extraFlags = [ "--force" ];
    brews = [
      "docker"
      "docker-credential-helper"
      "gh"
      "herdr"
      "rtk"
      "supabase"
    ];
    casks = [
      "wezterm"
      "claude-code"
      "codex"
      "handy"
    ];
  };
}
