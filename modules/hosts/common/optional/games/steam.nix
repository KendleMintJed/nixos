{...}: {
  flake.nixosModules.steam = {
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.games.steam;
  in {
    options.optionals.games.steam = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.games.autoEnable;
      };
    };

    config.programs.steam = lib.mkIf cfg.enable {
      enable = true;
      gamescopeSession.enable = true;
    };
  };
}
