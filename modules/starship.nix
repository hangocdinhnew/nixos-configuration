{ config, pkgs, ... }:

{
  programs.starship = {
    enable = true;

    enableFishIntegration = true;
    presets = [ "gruvbox-rainbow" ];
  };
}
