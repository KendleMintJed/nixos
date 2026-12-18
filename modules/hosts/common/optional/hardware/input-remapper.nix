{...}: {
  flake.nixosModules.inputRemapper = {
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.hardware.inputRemapper;
  in {
    options.optionals.hardware.inputRemapper = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = false;
      };
    };

    config.services.input-remapper = lib.mkIf cfg.enable {
      enable = true;
      enableUdevRules = true;
    };
  };
}
