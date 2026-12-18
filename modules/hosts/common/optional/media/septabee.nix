{inputs, ...}: {
  flake.nixosModules.septabee = {
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.media.septabee;
  in {
    options.optionals.media.septabee = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.media.autoEnable;
      };
    };

    imports = [inputs.septabee.nixosModules.default];

    config = lib.mkIf cfg.enable {
      programs.septabee.enable = true;
    };
  };
}
