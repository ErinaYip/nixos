{
  pkgs,
  eriniteLib,
  ...
} @ args:
with eriniteLib;
  mkModule args {
    configFn = {...}: {
      programs.hyprland = {
        enable = true;
        withUWSM = true;
        xwayland.enable = true;
        package = mkInputPkga "hyprland";
        portalPackage = mkInputPkgb "hyprland" "xdg-desktop-portal-hyprland";
      };

      environment = {
        systemPackages = with pkgs; [
          wl-clipboard
        ];

        localBinInPath = true;
        pathsToLink = [
          "/share/applications"
          "/share/xdg-desktop-portal"
        ];
      };

      xdg.portal = {
        enable = true;
        xdgOpenUsePortal = true;
        extraPortals = with pkgs; [xdg-desktop-portal-gtk];
        config = {
          hyprland = {
            default = ["hyprland" "gtk"];
            "org.freedesktop.impl.portal.FileChooser" = ["gtk"];
            "org.freedesktop.impl.portal.OpenURI" = ["gtk"];
          };
        };
      };

      nix.settings = {
        substituters = ["https://hyprland.cachix.org"];
        trusted-substituters = ["https://hyprland.cachix.org"];
        trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="];
      };
    };
  }
