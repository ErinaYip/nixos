{lib}: let
  raw = lib.generators.mkLuaInline;

  bindWithOpts = mods: dispatcher: opts: {
    _args = [
      mods
      (raw dispatcher)
      opts
    ];
  };
  bind = mods: dispatcher: bindWithOpts mods dispatcher {};

  directionName = {
    H = "left";
    L = "right";
    K = "up";
    J = "down";
  };

  resizeDelta = {
    H = {
      x = -50;
      y = 0;
    };
    L = {
      x = 50;
      y = 0;
    };
    K = {
      x = 0;
      y = -50;
    };
    J = {
      x = 0;
      y = 50;
    };
  };
in {
  gesture = [
    {
      fingers = 3;
      direction = "vertical";
      action = "workspace";
    }
  ];

  bind =
    [
      (bindWithOpts "SUPER + mouse:272" "hl.dsp.window.drag()" {mouse = true;})
      (bindWithOpts "SUPER + mouse:273" "hl.dsp.window.resize()" {mouse = true;})

      (bind "SUPER + Q" "hl.dsp.window.close()")
      (bind "SUPER + A" ''hl.dsp.window.fullscreen()'')
      (bind "SUPER + SHIFT + A" ''hl.dsp.window.fullscreen({ mode = "maximized" })'')
      (bind "SUPER + F" ''hl.dsp.window.float({ action = "toggle" })'')

      (bind "SUPER + R" ''hl.dsp.layout("colresize +conf")'')
      (bind "SUPER + SHIFT + R" ''hl.dsp.layout("colresize -conf")'')
      (bind "SUPER + SHIFT + mouse_up" ''hl.dsp.focus({ direction = "left" })'')
      (bind "SUPER + SHIFT + mouse_down" ''hl.dsp.focus({ direction = "right" })'')

      (bind "SUPER + CTRL + R" ''hl.dsp.exec_cmd("hyprctl reload")'')
      (bind "SUPER + CTRL + E" "hl.dsp.exit()")

      (bind "SUPER + Return" ''hl.dsp.exec_cmd("kitty")'')
      (bind "SUPER + T" ''hl.dsp.exec_cmd("kitty", { float = true })'')

      (bind "SUPER + B" ''hl.dsp.exec_cmd("firefox")'')
      # (bind "SUPER + C" ''hl.dsp.exec_cmd("code")'')
      (bind "SUPER + C" ''hl.dsp.exec_cmd("chromium")'')
      (bind "SUPER + D" ''hl.dsp.exec_cmd("fuzzel")'')
      (bind "SUPER + E" ''hl.dsp.exec_cmd("nemo")'')

      (bind "SUPER + mouse_up" ''hl.dsp.focus({ workspace = "r-1" })'')
      (bind "SUPER + mouse_down" ''hl.dsp.focus({ workspace = "r+1" })'')
      (bind "SUPER + P" ''hl.dsp.focus({ workspace = "r-1" })'')
      (bind "SUPER + N" ''hl.dsp.focus({ workspace = "r+1" })'')
      (bind "SUPER + I" ''hl.dsp.focus({ workspace = "r-1" })'')
      (bind "SUPER + U" ''hl.dsp.focus({ workspace = "r+1" })'')
      (bind "SUPER + minus" ''hl.dsp.focus({ workspace = "r-1" })'')
      (bind "SUPER + equal" ''hl.dsp.focus({ workspace = "r+1" })'')

      # (bind "SUPER + SHIFT + mouse_up" ''hl.dsp.window.move({ workspace = "r-1" })'')
      # (bind "SUPER + SHIFT + mouse_down" ''hl.dsp.window.move({ workspace = "r+1" })'')
      (bind "SUPER + SHIFT + P" ''hl.dsp.window.move({ workspace = "r-1" })'')
      (bind "SUPER + SHIFT + N" ''hl.dsp.window.move({ workspace = "r+1" })'')
      (bind "SUPER + SHIFT + I" ''hl.dsp.window.move({ workspace = "r-1" })'')
      (bind "SUPER + SHIFT + U" ''hl.dsp.window.move({ workspace = "r+1" })'')
      (bind "SUPER + SHIFT + minus" ''hl.dsp.window.move({ workspace = "r-1" })'')
      (bind "SUPER + SHIFT + equal" ''hl.dsp.window.move({ workspace = "r+1" })'')
    ]
    ++ (
      builtins.concatLists (builtins.genList (
          i: let
            ws = i + 1;
          in [
            (bind "SUPER + code:1${toString i}" "hl.dsp.focus({ workspace = ${toString ws} })")
            (bind "SUPER + SHIFT + code:1${toString i}" "hl.dsp.window.move({ workspace = ${toString ws} })")
          ]
        )
        9)
    )
    ++ (
      builtins.concatLists (
        map (x: [
          (bind "SUPER + ${x}" ''hl.dsp.focus({ direction = "${directionName.${x}}" })'')
          (bind "SUPER + SHIFT + ${x}" ''hl.dsp.window.move({ direction = "${directionName.${x}}" })'')
          (bindWithOpts
            "SUPER + ALT + ${x}"
            ''
              hl.dsp.window.resize( {
                x = ${toString resizeDelta.${x}.x},
                y = ${toString resizeDelta.${x}.y},
                relative = true }
              )
            ''
            {repeating = true;})
        ]) ["H" "L" "K" "J"]
      )
    );
}
