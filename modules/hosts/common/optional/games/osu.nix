{...}: {
  flake.nixosModules.osu = {
    pkgs,
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.games.osu;
  in {
    options.optionals.games.osu = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.games.autoEnable;
      };
    };

    config.environment.systemPackages = lib.mkIf cfg.enable [pkgs.osu-lazer-bin];
  };
}
