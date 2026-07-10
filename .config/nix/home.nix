{
  config,
  pkgs,
  ...
}:
{
  home.username = "erik";
  home.homeDirectory = "/home/erik";
  home.stateVersion = "25.05";

  programs = {
    direnv = {
      enable = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
    };

    home-manager.enable = true;
  };

  home.packages = [
    pkgs.awscli2
    pkgs.bat
    pkgs.delta
    pkgs.direnv
    pkgs.dust
    pkgs.eza
    pkgs.fd
    pkgs.fzf
    pkgs.ghostty
    pkgs.git
    pkgs.jq
    pkgs.keybase
    pkgs.keybase-gui
    pkgs.lazygit
    pkgs.neovim
    pkgs.nerd-fonts.martian-mono
    pkgs.nix
    pkgs.nixfmt-rfc-style
    pkgs.ripgrep
    pkgs.sd
    pkgs.starship
    pkgs.tree-sitter
    pkgs.unzip
    pkgs.uv
    pkgs.yazi
    pkgs.yq
    pkgs.zellij
    pkgs.zoxide
  ];
}
