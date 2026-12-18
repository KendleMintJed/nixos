{lib, ...}: {
  flake = {
    options = {
      media = lib.mkOption {
        type = with lib.types; attrsOf anything;
      };
    };
    config = {
      media = {
        wallpaper = ./wallpaper.svg;
        avatar = ./avatar.jpg;
        librewolfCatppuccin = ./librewolf-catppuccin.svg;
        discordTransparentTheme = ./discord-transparent.theme.css;
      };
    };
  };
}
