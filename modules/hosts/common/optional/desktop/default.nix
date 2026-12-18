{self, ...}: {
  flake.nixosModules.desktop = {
    pkgs,
    system,
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.desktop;
  in {
    options.optionals.desktop = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
      };
      defaultApps.enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
      };
    };

    imports = with self.nixosModules; [
      audio
      fonts
      sddm
      niri
      noctalia
      xdg
    ];

    config = lib.mkIf cfg.enable {
      nixpkgs.config.allowUnfree = lib.mkIf cfg.defaultApps.enable true;
      environment.systemPackages = lib.mkIf cfg.defaultApps.enable (with pkgs; [
        self.packages.${system}.ghostty

        wl-clipboard
        mpv
        nsxiv
        kdePackages.dolphin
        kdePackages.kio-admin
        yubioath-flutter
        keepassxc
        proton-vpn
        qbittorrent
        nicotine-plus
        obsidian
        anki
        heroic
        seafile-client
      ]);

      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };
      services.printing.enable = true;
    };
  };
}
