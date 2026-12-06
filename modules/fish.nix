{ config, pkgs, ... }:

{
  programs.fish = {
    enable = true;

    shellAliases = {
      "ll" = "eza -l --icons auto";
      "lla" = "eza -la --icons auto";
      "g" = "git";
    };

    interactiveShellInit = ''
      set -U fish_color_command green
    '';
  };
}
