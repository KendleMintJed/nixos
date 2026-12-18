{...}: {
  flake.nixosModules.minecraft = {
    pkgs,
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.games.minecraft;
  in {
    options.optionals.games.minecraft = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.games.autoEnable;
      };
    };

    config.environment.systemPackages = lib.mkIf cfg.enable [pkgs.prismlauncher];
  };
}
