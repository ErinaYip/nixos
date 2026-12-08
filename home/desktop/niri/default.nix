{
  lib,
  config,
  eriniteLib,
  ...
} @ args:
with eriniteLib;
  mkModule args {
    configFn = _: {
      wayland.windowManager.niri = {
        enable = true;
        portalPackage = null;
        systemd.enable = false;

        settings = lib.mkMerge [
          (import ./settings.nix)
          (import ./binds.nix)
          (import ./rules.nix)
          (import ./stylix.nix {inherit config lib;})
        ];
      };
    };
  }
