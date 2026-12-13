{self, ...}: {
  flake.nixosModules.core = {
    pkgs,
    system,
    host,
    ...
  }: {
    imports = with self.nixosModules; [
      # users
      kendle

      # system
      locale
      nh
      yubikey
      polkit
      catppuccin

      # applications
      nvf
      bat
      lazygit
    ];

    nix.settings = {
      experimental-features = ["nix-command" "flakes"];
      download-buffer-size = 524288000;
    };

    networking = {
      hostName = host;
      networkmanager.enable = true;
    };

    environment.systemPackages =
      (with self.packages.${system}; [
        git
        yazi
        delta
      ])
      ++ (with pkgs; [
        devenv
        openvpn
        ripgrep
        fd
        dust
        tldr
        eza
        wget
        zip
        unzip
        htop
        btop
      ]);

    services.udisks2.enable = true;

    system.stateVersion = "25.05";
  };
}
