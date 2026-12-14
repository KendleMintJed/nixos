{self, ...}: {
  flake.nixosModules.noctalia = {
    system,
    lib,
    config,
    ...
  }: {
    options.optionals.desktop.noctalia = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.desktop.enable;
      };
    };

    config = lib.mkIf config.optionals.desktop.noctalia.enable {
      programs.noctalia = {
        enable = true;
        systemd.enable = true;
        package = self.packages.${system}.noctalia;
      };
    };
  };
}
