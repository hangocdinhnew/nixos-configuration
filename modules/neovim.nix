{ config, pkgs, inputs, ... }:

{
  programs.nixvim = {
    enable = true;

    defaultEditor = true;
  };
}
