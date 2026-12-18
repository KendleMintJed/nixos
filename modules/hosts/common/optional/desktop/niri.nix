{self, ...}: {
  flake.nixosModules.niri = {
    system,
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.desktop.niri;
  in {
    options.optionals.desktop.niri = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.desktop.enable;
      };
    };

    config = lib.mkIf cfg.enable {
      services.logind.settings.Login.HandlePowerKey = "ignore";

      programs = {
        niri = {
          enable = true;
          package = self.packages.${system}.niri;
        };

        xwayland.enable = true;
      };
    };
  };
}
