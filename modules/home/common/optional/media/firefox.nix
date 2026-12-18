{self, ...}: {
  flake.homeModules.firefox = {
    config,
    pkgs,
    lib,
    system,
    ...
  }: let
    cfg = config.optionals.media.firefox;
  in {
    options.optionals.media.firefox = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.media.autoEnable;
      };
    };

    config = lib.mkIf cfg.enable {
      programs.librewolf = self.configs.firefox {inherit pkgs lib system;};

      home.file.stylus-storage = {
        source = "${self.packages.${system}.catppuccin-stylus}/storage.js";
        target = ".librewolf/default/browser-extension-data/{7a7a4a92-a2a0-41d1-9fd7-1e92480d612d}/storage.js";
        force = true;
      };
    };
  };
}
