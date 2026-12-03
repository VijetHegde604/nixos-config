{ settings, pkgs, ... }:
{
  users.users.${settings.username} = {
    isNormalUser = true;
    description = "Vijet Hegde";
    extraGroups = [
      "wheel"
      "networkmanager"
      "docker"
      "video"
    ];
  };
  security.sudo.wheelNeedsPassword = true;

  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };

  systemd.services.sys-monitor-api =
    let
      monitorPython = pkgs.python3.withPackages (pythonPackages: [ pythonPackages.psutil ]);
    in
    {
      description = "Python System Monitoring API";
      path = [ pkgs.iproute2 ];

      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];
      wantedBy = [ "multi-user.target" ];

      serviceConfig = {
        Type = "simple";
        User = "${settings.username}";
        WorkingDirectory = "/home/${settings.username}/system-monitor-api";

        ExecStart = "${monitorPython}/bin/python3 /home/${settings.username}/system-monitor-api/system-monitor.py";

        Restart = "always";
        RestartSec = 5;

        NoNewPrivileges = true;
        PrivateTmp = true;
      };
  };

}
