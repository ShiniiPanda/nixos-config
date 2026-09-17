{ config, osConfig, lib, pkgs, userSettings, inputs, ... }:
let
  super = "SUPER";
  terminal = "ghostty";
  browser = userSettings.browser;
  launcher = userSettings.launcher;
  fileManager = userSettings.fileManager;
  hyprland-plugins =
    inputs.hyprland-plugins.packages.${pkgs.stdenv.hostPlatform.system};


  lua = lib.generators.mkLuaInline;
  dsp = {
    exec = cmd: lua ''hl.dsp.exec_cmd("${cmd}")'';
    close = lua "hl.dsp.window.close()";
    fullscreen = lua "hl.dsp.window.fullscreen()";
    exit  = lua "hl.dsp.exit()";
    float = lua "hl.dsp.window.float()";
    toggleSpecial = special: lua ''hl.dsp.workspace.toggle_special("${special}")'';
    focus = type: value: lua ''hl.dsp.focus({ ${type} = "${value}" })'';
    moveToWorkspace = ws: lua ''hl.dsp.window.move({ workspace = "${ws}" })''; 
    moveToMonitor = monitor: lua ''hl.dsp.workspace.move({ monitor = "${monitor}" })'';
    mouse = {
      drag = lua "hl.dsp.window.drag()";
      resize = lua "hl.dsp.window.resize()";
      flag = lua "{ mouse = true }";
    };
  };
  bind = keys: dispatcher: { _args = [ keys dispatcher ]; };
  bindF = keys: dispatcher: flags: { _args = [ keys dispatcher flags ]; };
in {

  imports = [ ./waybar.nix ../apps/grimblast.nix ];

  home.packages = with pkgs; [ hyprpaper ];

  services.hyprpolkitagent.enable = true;

  gtk.cursorTheme = {
    package = pkgs.quintom-cursor-theme;
    name = if (config.stylix.polarity == "light") then
      "Quintom_Ink"
    else
      "Quintom_Snow";
    size = 32;
  };

  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = true;
    xwayland.enable = true;
    package = null;
    portalPackage = null;
    configType = "lua";

    plugins = [

      # (pkgs.callPackage "${inputs.hyprexpo}/default.nix" {
      #   hyprland =
      #     inputs.hyprexpo.packages.${pkgs.stdenv.hostPlatform.system}.hyprexpo;
      # })
      # inputs.hyprexpo.packages.${pkgs.stdenv.hostPlatform.system}.hyprexpo
    ];

    settings = {

      env = [
        { _args = [ "XCURSOR_SIZE" "32"]; }
        { _args = [ "HYPRCURSOR_SIZE" "32"]; }
      ];

      config = {
        general = {

          gaps_in = 5;
          gaps_out = 20;

          border_size = 2;

          resize_on_border = false;

          allow_tearing = false;

          layout = "dwindle";
        };

        decoration = {
          rounding = 10;

          active_opacity = 1.0;
          inactive_opacity = 1.0;

          blur = {
            enabled = true;
            size = 3;
            passes = 1;
            vibrancy = 0.1696;
          };
        };

        misc = {
          force_default_wallpaper = -1;
          disable_hyprland_logo = lib.mkForce false;
        };

        # animations = {
        #   enabled = true;
        #   bezier = "myBezier, 0.05, 0.9, 0.1, 1.05";
        #   animation = [
        #     "windows, 1, 7, myBezier"
        #     "windowsOut, 1, 7, default, popin 80%"
        #     "border, 1, 10, default"
        #     "borderangle, 1, 8, default"
        #     "fade, 1, 7, default"
        #     "workspaces, 1, 6, default"
        #   ];
        # };

        input = {
          kb_layout = "us,eg";
          kb_variant = "";
          kb_model = "";
          kb_options = "grp:alt_shift_toggle";
          kb_rules = "";
          follow_mouse = 1;
          sensitivity = 0; # From -1.0 to 1.0.
          touchpad = { natural_scroll = false; };
        };

        device = [{
          name = "epic-mouse-v1";
          sensitivity = -0.5;
        }];

        dwindle = { preserve_split = true; };

        master = { new_status = "master"; };
      };


      monitor = [
        {
          output = "eDP-1";
          mode = "1920x1080@144";
          position = "0x0";
          scale = 1;
          bitdepth = 8;
        }
        {
          output = "HDMI-A-1";
          mode = "1920x1080@60";
          position = "1920x150";
          scale = 1;
          bitdepth = 8;
        }
        # ",preferred,auto,1"
        # "eDP-1,1920x1080@144,0x0,1,bitdepth,8"
        # "HDMI-A-1,1920x1080@60,1920x250,1,bitdepth,8"
      ];


      bind = [
        # "${super}, Q, exec, ${terminal}"
        # "${super}, C, killactive,"
        # "${super}, M, exit,"
        # "${super}, E, exec, ${fileManager}"
        # "${super}, V, togglefloating,"
        # "${super}, S, exec, killall rofi || rofi -show drun -show-icons"
        # "${super}, B, exec, ${browser}"
        # "${super}_SHIFT, A, exec, pavucontrol"
        # "${super}_SHIFT, M, exec, spotify"
        # "${super}_SHIFT, D, exec, vesktop"
        # "${super}_SHIFT, S, exec, grimblast --freeze --notify copy area"
        # "${super}_SHIFT, semicolon, exec, killall rofi || rofi -modi emoji:rofimoji -show emoji"
        # "${super}_SHIFT, E, exec, kitty -e zsh -c 'source ~/.zshrc; lfcd; exec zsh'"
        # "${super}_SHIFT, T, exec, kitty /home/panda/nix/themes/change.sh"

        (bind "${super} + Q" (dsp.exec "${terminal}"))
        (bind "${super} + C" dsp.close)
        (bind "${super} + M" dsp.exit)
        (bind "${super} + E" (dsp.exec "${fileManager}"))
        (bind "${super} + V" dsp.float)
        (bind "${super} + S" (dsp.exec "killall rofi || rofi -show drun -show-icons"))
        (bind "${super} + B" (dsp.exec "${browser}"))
        (bind "${super} + A" (dsp.exec "pavucontrol"))
        (bind "${super} + SHIFT + M" (dsp.exec "spotify"))
        (bind "${super} + SHIFT + D" (dsp.exec "vesktop"))
        (bind "${super} + SHIFT + S" (dsp.exec "grimblast --freeze --notify copy area"))
        (bind "${super} + SHIFT + SEMICOLON" (dsp.exec "killall rofi || rofi -modi emoji:rofimoji -show emoji"))
        (bind "${super} + SHIFT + E" (dsp.exec "kitty -e zsh -c 'source ~/.zshrc; lfcd; exec zsh'"))
        (bind "${super} + T" (dsp.exec "kitty /home/panda/nix/themes/change.sh"))


        # Hypr Expo
        #"${super}, tab, hyprexpo:expo, toggle"

        # Move focus with mainMod + arrow keys
        # "${super}, left, movefocus, l"
        # "${super}, right, movefocus, r"
        # "${super}, up, movefocus, u"
        # "${super}, down, movefocus, d"

        # Move focus to monitor/window based on direction
        (bind "${super} + Left" (dsp.focus "direction" "l"))
        (bind "${super} + Right" (dsp.focus "direction" "r"))
        (bind "${super} + Up" (dsp.focus "direction" "u"))
        (bind "${super} + Down" (dsp.focus "direction" "d"))

        # Move workspace to monitor [num]
        (bind "${super} + W + 1" (dsp.moveToMonitor "0"))
        (bind "${super} + W + 2" (dsp.moveToMonitor "1"))

        # Move resizing for windows
        (bindF "${super} + mouse:272" dsp.mouse.drag dsp.mouse.flag)
        (bindF "${super} + mouse:273" dsp.mouse.resize dsp.mouse.flag)

        # Switch workspaces with mainMod + [0-9]
        # "${super}, 1, workspace, 1"
        # "${super}, 2, workspace, 2"
        # "${super}, 3, workspace, 3"
        # "${super}, 4, workspace, 4"
        # "${super}, 5, workspace, 5"
        # "${super}, 6, workspace, 6"
        # "${super}, 7, workspace, 7"
        # "${super}, 8, workspace, 8"
        # "${super}, 9, workspace, 9"
        # "${super}, 0, workspace, 10"


        # Move active window to a workspace with mainMod + SHIFT + [0-9]
        # "${super}_SHIFT, 1, movetoworkspace, 1"
        # "${super}_SHIFT, 2, movetoworkspace, 2"
        # "${super}_SHIFT, 3, movetoworkspace, 3"
        # "${super}_SHIFT, 4, movetoworkspace, 4"
        # "${super}_SHIFT, 5, movetoworkspace, 5"
        # "${super}_SHIFT, 6, movetoworkspace, 6"
        # "${super}_SHIFT, 7, movetoworkspace, 7"
        # "${super}_SHIFT, 8, movetoworkspace, 8"
        # "${super}_SHIFT, 9, movetoworkspace, 9"
        # "${super}_SHIFT, 0, movetoworkspace, 10"

        #"${super}_SHIFT, S, exec, flameshot gui -c -p ${screenshotsPath}"

        # Example special workspace (scratchpad)
        # "${super}, F, togglespecialworkspace, magic"
        # "${super}_SHIFT, F, movetoworkspace, special:magic"
        (bind "${super} + F" (dsp.toggleSpecial "magic"))
        (bind "${super} + SHIFT + F" (dsp.moveToWorkspace "special:magic"))

        # Scroll through existing workspaces with mainMod + scroll
        # "${super}, mouse_down, workspace, e+1"
        # "${super}, mouse_up, workspace, e-1"

      ] ++ builtins.genList (x: (bind "${super} + ${toString (x + 1)}" (dsp.focus "workspace" "${toString (x + 1)}"))) 9
        ++ builtins.genList (x: (bind "${super} + SHIFT + ${toString (x + 1)}" (dsp.moveToWorkspace "${toString (x + 1)}"))) 9;

      # bindm = [
      #   "${super}, mouse:272, movewindow"
      #   "${super}, mouse:273, resizewindow"
      # ];

      on = {
        _args = [
          "hyprland.start"
          (lua ''
            function()
              hl.exec_cmd("hyprpaper")
              hl.exec_cmd("mako")
              hl.exec_cmd("nm-applet")
              hl.exec_cmd("blueman-applet")
              hl.exec_cmd("waybar")
            end
          '')
        ];
      };

      window_rule = {
        name = "supress-maximize-events";
        match.class = ".*";
        suppress_event = "maximize";
      };

      # exec-once = [
      #   "hyprpaper"
      #   "mako"
      #   "nm-applet"
      #   "blueman-applet"
      #   "waybar"
      #   #"flameshot"
      # ];
    };
    

    # extraConfig = ''
    #   windowrule {
    #     name = supress-maximize-events
    #     match:class = .*
    #     suppress_event = maximize
    #   }
    # '';
  };
}
