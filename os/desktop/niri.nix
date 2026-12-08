{eriniteLib, ...} @ args:
with eriniteLib;
  mkModule args {
    configFn = {...}: {
      programs.niri = {
        enable = true;
      };
    };
  }
