{self, ...}: {
  flake.nixosModules.ortieConfig = {config, ...}: {
    imports = with self.nixosModules; [
      ortieHardware
      core
      optionals
    ];

    optionals = {
      grub.useOSProber = true;
      hardware = {
        nvidia = {
          enable = true;
          package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
        };

        logitech.enable = true;
        inputRemapper.enable = true;
      };

      media = {
        autoEnable = true;
        concord.enable = false;
      };
      games.autoEnable = true;
    };

    swapDevices = [
      {
        device = "/var/lib/swapfile";
        size = 64 * 1024;
      }
    ];
  };
}
