{
  pkgs,
  inputs,
  settings,
  ...
}:

let
  unstable = import inputs.nixpkgs {
    system = pkgs.stdenv.hostPlatform.system;
  };
in
{
  networking = {
    hostName = settings.hostname;

    networkmanager.enable = false;

    dhcpcd.enable = false;
    useDHCP = false;

    interfaces.enp2s0.ipv4.addresses = [
      {
        address = "192.168.1.70";
        prefixLength = 24;
      }
    ];

    defaultGateway.address = "192.168.1.1";

    nameservers = [
      "192.168.1.69"
      "1.1.1.1"
    ];

    firewall = {
      enable = false;
    };
  };

  # Manages DNS
  services.resolved.enable = true;

  services.tailscale = {
    enable = true;
    package = unstable.tailscale;
  };

  services.netbird = {
    enable = true;
    package = unstable.netbird;
  };
}
