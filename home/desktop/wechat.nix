{
  pkgs,
  eriniteLib,
  ...
} @ args:
eriniteLib.mkModule args {
  configFn = _: {
    home.packages = [pkgs.wechat];

    xdg.desktopEntries.wechat = {
      name = "WeChat";
      genericName = "WeChat";
      exec = "env WAYLAND_DISPLAY= DISPLAY=:0 QT_QPA_PLATFORM=xcb GTK_IM_MODULE=fcitx QT_IM_MODULE=fcitx XMODIFIERS=@im=fcitx wechat %U";
      icon = "wechat";
      terminal = false;
      type = "Application";
      categories = ["Network" "InstantMessaging"];
      comment = "WeChat Desktop";
    };
  };
}
