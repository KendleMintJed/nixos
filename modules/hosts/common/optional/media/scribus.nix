{...}: {
  flake.nixosModules.scribus = {
    pkgs,
    lib,
    config,
    ...
  }: {
    options.optionals.media.scribus = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.media.autoEnable;
      };
    };

    config = lib.mkIf config.optionals.media.scribus.enable {
      environment.systemPackages = [pkgs.scribus];
    };
  };
}
