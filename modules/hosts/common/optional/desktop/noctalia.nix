{self, ...}: {
  flake.nixosModules.noctalia = {
    system,
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.desktop.noctalia;
  in {
    options.optionals.desktop.noctalia = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.desktop.enable;
      };
    };

    config = lib.mkIf cfg.enable {
      programs.noctalia = {
        enable = true;
        systemd.enable = true;
        package = self.packages.${system}.noctalia;
      };
    };
  };
}
