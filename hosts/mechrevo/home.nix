{
  lib,
  pkgs,
  ...
}: {
  home.packages = with pkgs; [
    # materialgram
    ollama-cuda

    podman-desktop
    jetbrains.idea
    jadx
    wireshark
  ];

  home.sessionVariables = {
    # Required for quantized KV cache below.
    OLLAMA_FLASH_ATTENTION = "1";
    # Halves KV cache; 32k context costs ~0.5GiB instead of ~1.0GiB.
    OLLAMA_KV_CACHE_TYPE = "q8_0";
    OLLAMA_CONTEXT_LENGTH = "32768";
    # Parallel slots would multiply the KV cache and overflow VRAM.
    OLLAMA_NUM_PARALLEL = "1";
    OLLAMA_MAX_LOADED_MODELS = "1";
    # Avoid reloading the model, cold loads are slow with 14GiB of RAM.
    OLLAMA_KEEP_ALIVE = "30m";
  };

  wayland.windowManager.niri.settings._children = lib.mkAfter [
    {
      output = {
        _args = ["eDP-2"];
        scale = 1.6;
        mode = "2560x1600@180.0";
        transform = "90";
      };
    }
    {
      output = {
        _args = ["DP-3"];
        scale = 1.0;
        mode = "1920x1080@260.0";
      };
    }
  ];

  wayland.windowManager.hyprland.extraLuaFiles."00-monitors" = let
    eDP = "China Star Optoelectronics Technology Co. Ltd MNG007DA5-4";
    DP = "HKC OVERSEAS LIMITED X5 0000000000001";
  in ''
    hl.monitor({
      output = "desc:${eDP}",
      mode = "2560x1600@180.00Hz",
      position = "0x0",
      scale = 1.6,
      transform = 0,
    })

    for _, mon in ipairs(hl.get_monitors()) do
      if mon.description == "${DP}" then
        hl.workspace_rule({ workspace = "2", monitor = "${DP}", default = true, })
        hl.workspace_rule({ workspace = "1", monitor = "${eDP}", default = true, layout = "dwindle", })

        hl.monitor({
          output = "desc:${eDP}",
          mode = "2560x1600@180.00Hz",
          position = "0x0",
          scale = 1.6,
          transform = 1,
        })

        hl.monitor({
          output = "desc:${DP}",
          mode = "1920x1080@260.00Hz",
          position = "1000x0",
          scale = 1,
        })

        break
      end
    end
  '';
}
