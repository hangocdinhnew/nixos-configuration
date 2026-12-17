{
  config,
  pkgs,
  inputs,
  ...
}:

{
  home.username = "hangocdinh";
  home.homeDirectory = "/home/hangocdinh";

  imports = [
    inputs.nixvim.homeModules.nixvim

    ./modules/emacs.nix
    ./modules/wezterm.nix
    ./modules/zsh.nix
    ./modules/qtile.nix
    ./modules/fish.nix
    ./modules/zoxide.nix
    ./modules/starship.nix
    ./modules/neovim.nix
    ./modules/direnv.nix
  ];

  home.stateVersion = "24.05";

  fonts.fontconfig.enable = true;

  home.packages = with pkgs; [
    pkgs.nerd-fonts.hack
    eza
    git
    lazygit
    gh
    wezterm
    devenv
    ripgrep
    grim
    krita
    protonplus
    btop
    zellij
    ungoogled-chromium
    fzf
    mpv
    jq
    fd

    shfmt

    nixd
    nixfmt

    lua-language-server
    clang-tools
    rust-analyzer
    neocmakelsp
    pyright

    zigscient
  ];

  programs.emacs = {
    enable = true;
    package = pkgs.emacs-pgtk;
  };

  programs.firefox.enable = true;
  programs.firefox.configPath = "${config.xdg.configHome}/mozilla/firefox";

  services.flameshot = {
    enable = true;
  };

  programs.home-manager.enable = true;
}
