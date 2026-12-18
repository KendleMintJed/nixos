{...}: {
  flake.nixosModules.nvidia = {
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.hardware.nvidia;
  in {
    options.optionals.hardware.nvidia = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = false;
      };
      laptop = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.hardware.laptop.enable;
      };
      package = lib.mkOption {
        type = with lib.types; (nullOr package);
        default = null;
      };
    };

    config = lib.mkIf cfg.enable {
      services.xserver.videoDrivers = ["nvidia"];
      hardware.nvidia = {
        modesetting.enable = true;
        open = false;
        prime = lib.mkIf cfg.laptop {
          offload = {
            enable = true;
            enableOffloadCmd = true;
          };
        };
        package = lib.mkIf (cfg.package != null) cfg.package;
      };
    };
  };
}
