{...}: {
  flake.nixosModules.gimp = {
    pkgs,
    lib,
    config,
    ...
  }: {
    options.optionals.media.gimp = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.media.autoEnable;
      };
    };

    config = lib.mkIf config.optionals.media.gimp.enable {
      environment.systemPackages = [pkgs.gimp];
    };
  };
}
