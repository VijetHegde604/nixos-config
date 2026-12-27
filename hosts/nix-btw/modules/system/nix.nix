{ settings, ... }:

{
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
      trusted-users = [ "@wheel" ];
      connect-timeout = 5;
    };

  };

  nixpkgs.config.allowUnfree = true;

  # Enable nh (Nix Helper)
  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep 3 --no-direnv";
    flake = settings.configRepoPath;
  };

  documentation.enable = false;  # disable the offline documentation for packages
}
