{ lib, pkgs, settings, ... }:

{
  services.greetd = lib.mkIf (builtins.elem settings.desktopEnvironment [ "niri-dms" "niri-noctalia" "umbriel-noctalia" "mango-dms" ]) {
    enable = true;
    settings = {
      initial_session = {
        command = if settings.desktopEnvironment == "mango-dms" then "mango"
          else if settings.desktopEnvironment == "umbriel-noctalia" then "start-umbriel"
          else "niri-session";
        user = settings.username;
      };
      default_session = {
        command = "${pkgs.bash}/bin/sh";
        user = settings.username;
      };
    };
  };

  programs.niri = lib.mkIf (builtins.elem settings.desktopEnvironment [ "niri-dms" "niri-noctalia" ]) {
    enable = true;
    package = pkgs.niri;
  };

  programs.mango.enable = settings.desktopEnvironment == "mango-dms";

  programs.noctalia = lib.mkIf (builtins.elem settings.desktopEnvironment [ "niri-noctalia" "umbriel-noctalia" ]) {
    enable = true;
    systemd.enable = true;
  };

  nix.settings = lib.mkIf (builtins.elem settings.desktopEnvironment [ "niri-noctalia" "umbriel-noctalia" ]) {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  services.desktopManager.cosmic.enable = settings.desktopEnvironment == "cosmic";
  services.displayManager.cosmic-greeter.enable = settings.desktopEnvironment == "cosmic";

  services.desktopManager.plasma6.enable = settings.desktopEnvironment == "kde-plasma";
  services.displayManager.sddm.enable = settings.desktopEnvironment == "kde-plasma";

  services.displayManager.autoLogin = {
    enable = true;
    user = settings.username;
  };

  programs.seahorse.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
    ];

    xdgOpenUsePortal = true;

    config = lib.mkIf (settings.desktopEnvironment == "umbriel-noctalia") {
      common = {
        default = "gtk";
        "org.freedesktop.impl.portal.ScreenCast" = "umbriel";
        "org.freedesktop.impl.portal.Screenshot" = "umbriel";
      };
    };
  };
}
