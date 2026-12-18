{
  self,
  inputs,
  ...
}: {
  flake.homeModules.nixcord = {
    lib,
    config,
    ...
  }: let
    cfg = config.optionals.media.nixcord;
  in {
    options.optionals.media.nixcord = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = config.optionals.media.autoEnable;
      };
    };

    imports = [inputs.nixcord.homeModules.nixcord];

    config = lib.mkIf cfg.enable {
      nixpkgs.config.allowUnfree = true;

      programs.nixcord = {
        enable = true;
        discord = {
          phoenix = {
            enable = true;
            clientMod = "sunbird";
            sunbird.themes = {
              transparent = self.media.discordTransparentTheme;
            };
          };
        };
        config = {
          themeLinks = ["https://catppuccin.github.io/discord/dist/catppuccin-mocha-blue.theme.css"];
          enabledThemeLinks = ["https://catppuccin.github.io/discord/dist/catppuccin-mocha-blue.theme.css"];
          plugins.sunbird = {
            always-expand-roles.enable = true;
            bigger-stream-preview.enable = true;
            call-timer.enable = true;
            clear-urls.enable = true;
            desktop-themes = {
              enable = true;
              theme = "file:transparent.theme.css";
            };
            disable-call-idle.enable = true;
            double-click-voice-channel.enable = true;
            emoji-spam.enable = true;
            fakenitro.enable = true;
            favorite-anything.enable = true;
            fix-embeds.enable = true;
            game-activity-toggle.enable = true;
            gif-names.enable = true;
            gif-paste.enable = true;
            gif-provider-switcher.enable = true;
            member-count.enable = true;
            message-latency.enable = true;
            message-logger.enable = true;
            no-ads.enable = true;
            permissions-viewer.enable = true;
            platform-indicators.enable = true;
            read-all.enable = true;
            relationship-notifier.enable = true;
            reverse-image-search.enable = true;
            reviewdb.enable = true;
            send-and-forget.enable = true;
            send-timestamps.enable = true;
            server-list-indicators.enable = true;
            shader-background.enable = true;
            show-me-your-name.enable = true;
            show-timeout-duration.enable = true;
            silent-message-toggle.enable = true;
            stream-codec-selector.enable = true;
            translate.enable = true;
            unsuppress-embeds.enable = true;
            valid-user.enable = true;
            view-icons.enable = true;
            view-raw.enable = true;
            voice-indicator.enable = true;
          };
        };
      };
    };
  };
}
