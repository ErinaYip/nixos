{
  lib,
  pkgs,
  default,
  ...
}: {
  specialisation.sunshine = {
    configuration = {...}: {
      environment.etc."specialisation".text = "sunshine";

      services.sunshine = {
        enable = true;
        autoStart = true;
        openFirewall = true;
        capSysAdmin = true;
        settings = {
          locale = "zh";
          capture = "kms";
          encoder = "vaapi";
          output_name = "DP-2";
          # encoder = "nvenc";
        };
      };

      networking.firewall = {
        allowedTCPPorts = [
          47984
          47989
          47990
          48010
        ];
        allowedUDPPorts = [
          47998
          47999
          48000
          48002
          48010
        ];
      };

      boot.kernelModules = ["uinput"];

      # Fake monitor on the unused amdgpu DP-2 connector so Hyprland and
      # Sunshine keep working when every physical display is off.
      # `video=DP-2:e` forces the connector on (skips the DDC probe gate),
      # which makes DRM consume the firmware EDID override below.
      boot.kernelParams = [
        "drm.edid_firmware=DP-2:edid/virtual-1080p.bin"
        "video=DP-2:e"
      ];

      hardware.firmware = [
        (pkgs.runCommand "edid-virtual-1080p" {} ''
          mkdir -p $out/lib/firmware/edid
          printf '%s' \
            'AP///////wAx2AEAAQAAAAEkAQSlNR54Cu6Ro1RMmSYPUFQhCADRwIHAAQEBAQEBAQEBAQEBAjqAGHE4LUBYLEUAEyshAAAeAAAA/QAySx5VEQAKICAgICAgAAAA/ABWaXJ0dWFsMTA4MAogAR0AclHQHiBuKFUAEyshAAAeAPc=' \
            | base64 -d > $out/lib/firmware/edid/virtual-1080p.bin
        '')
      ];

      # Closing the lid must not suspend a headless Sunshine host.
      services.logind.settings.Login = {
        HandleLidSwitch = lib.mkForce "ignore";
        HandleLidSwitchExternalPower = lib.mkForce "ignore";
      };

      home-manager.users.${default.username} = {
        wayland.windowManager.hyprland.extraLuaFiles = {
          "10-sunshine" = let
            eDP = "China Star Optoelectronics Technology Co. Ltd MNG007DA5-4";
            DP = "HKC OVERSEAS LIMITED X5 0000000000001";
          in ''
            hl.monitor({ output = "desc:${eDP}", disabled = true })
            hl.monitor({ output = "desc:${DP}", disabled = true })

            hl.monitor({
              output = "DP-2",
              mode = "1920x1080@60.00Hz",
              position = "0x0",
              scale = 1,
            })
            hl.workspace_rule({ workspace = "1", monitor = "DP-2", default = true })
          '';
        };
      };
    };
  };
}
