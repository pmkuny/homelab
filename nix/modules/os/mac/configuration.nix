{ pkgs, username, ... }: {
  environment.systemPackages = [ 
    pkgs.git 
    pkgs.tree
    ];

  nixpkgs = {
    config = {
      allowUnfree = true;
    };
  };

  programs.zsh = {
    enable = true;
    # Append /etc/paths.d entries after Nix paths so Nix stays first in PATH
    # (bare /usr/libexec/path_helper puts /usr/bin ahead of Nix profiles).
    loginShellInit = ''
      for f in /etc/paths.d/*(N); do
        [ -f "$f" ] || continue
        while IFS= read -r dir || [ -n "$dir" ]; do
          [ -n "$dir" ] || continue
          dir="''${dir/#\~/$HOME}"
          case ":$PATH:" in
            *":$dir:"*) ;;
            *) export PATH="$PATH:$dir" ;;
          esac
        done < "$f"
      done
    '';
  };

  system.stateVersion = 6;  # for macOS 26

  system.primaryUser = username;

  users.users.${username}.home = "/Users/${username}";


  # Determinate Nix will manage nix itself, instead of Nix Darwin
  nix.enable = false;
  homebrew.enable = true;
}
