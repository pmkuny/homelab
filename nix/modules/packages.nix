{ pkgs, ... }:

{
  home.packages = [
    pkgs.starship
    pkgs.rustup
    pkgs.clang-tools
    pkgs.scons
    pkgs.git-lfs
    pkgs.ollama
    pkgs.wireguard-tools
    pkgs.nerd-fonts.jetbrains-mono
    pkgs.tmux
    pkgs.fastfetch
    pkgs.jujutsu
    pkgs.bitwarden-cli
    pkgs.age
    pkgs.sops
  ] ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isLinux [
    pkgs.antigravity-cli
    pkgs.google-chrome
    pkgs.vlc
    pkgs.discord
    pkgs.element-desktop
    pkgs.tailscale
    pkgs.steam
  ];
}
