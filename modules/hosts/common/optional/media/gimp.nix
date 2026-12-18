{...}: {
  flake.nixosModules.gimp = {
    pkgs,
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.media.gimp;
  in {
    options.optionals.media.gimp = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.media.autoEnable;
      };
    };

    config = lib.mkIf cfg.enable {
      environment.systemPackages = [pkgs.gimp];
    };
  };
}
