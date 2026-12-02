{ inputs, settings,... }:

{
  imports = [
    ./hardware-configuration.nix

    (inputs.import-tree ./modules)

  ];

  system.stateVersion = settings.systemVersion;
}
