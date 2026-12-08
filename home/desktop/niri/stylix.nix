{
  lib,
  config,
  ...
}: let
  colors = config.lib.stylix.colors.withHashtag;
in
  lib.mkIf config.stylix.enable {
    layout = {
      border = {
        active-color = colors.base0D;
        inactive-color = colors.base03;
        urgent-color = colors.base08;
      };

      focus-ring = {
        active-color = colors.base0D;
        inactive-color = colors.base03;
        urgent-color = colors.base08;
      };

      tab-indicator = {
        active-color = colors.base0D;
        inactive-color = colors.base03;
        urgent-color = colors.base08;
      };
    };
  }
