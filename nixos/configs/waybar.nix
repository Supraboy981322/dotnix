{ pkgs, ... }:
{
   part_1 = {
      position = "top";
      height = 26;
      cursor = false;
      layer = "top";
      margin-left = 0;
      margin-right = 0;
      margin-top = 0;
      margin-bottom = 0;
      reload_style_on_change = true;
      spacing = 0;
      border-radius = 25;

      battery = {
         format = "{capacity}% {icon}";
         format-charging = "{icon}";
         format-discharging = "{icon}";
         format-full = "󰂅";
         format-icons = {
            charging = [ "󰢜" "󰂆" "󰂇" "󰂈" "󰢝" "󰂉" "󰢞" "󰂊" "󰂋" "󰂅" ];
            default = [ "󰁺" "󰁻" "󰁼" "󰁽" "󰁾" "󰁿" "󰂀" "󰂁" "󰂂" "󰁹" ];
         };
         format-plugged = "";
         interval = 5;
         states = {
            critical = 10;
            warning = 20;
         };
         tooltip-format-charging = "{power:>1.0f}W↑ {capacity}%";
         tooltip-format-discharging = "{power:>1.0f}W↓ {capacity}%";
      };

      bluetooth = {
         format = "";
         format-connected = "󰂱";
         format-disabled = "󰂲";
         format-no-controller = "";
         tooltip-format = "Devices connected: {num_connections}";
      };

      "clock#time" = {
         format = "  {:%I:%M %p }";
         tooltip = false;
      };

      "clock#date" = {
         format = " {:%A | %B %e }";
         tooltip = true;
         tooltip-format = "<tt><small>{calendar}</small></tt>";
      };

      cpu = {
         format = "󰍛 {usage}%";
         interval = 2;
      };

      memory = {
         format = " {percentage}%";
         interval = 2;
         tooltip = true;
         tooltip-format = ''
            total (GiB): {used} / {total} ({percentage}%)
            swap (GiB): {swapUsed} / {swapTotal} ({swapPercentage}%)
         '';
      };

      "custom/bt" = {
         format = "";
      };

      "custom/lock" = {
         format = " ";
         on-click = "hyprlock";
         tooltip = false;
      };

      "custom/nixos" = {
         format = "";
      };

      "custom/notif_mode" = {
         format = "{}";
         exec = pkgs.writeShellScript "notif_mode_icon" ''
            is_enabled=$(
               (makoctl mode | grep 'dnd') &>/dev/null
               echo $?
            )
            icon="$((($is_enabled)) && echo "" || echo "")"
            tooltip="$((($is_enabled)) && echo "normal" || echo "do not disturb")"
            echo '
            {
               "text": "'"$icon"'",
               "class":"'"$((($is_enabled)) && echo "off" || echo "on")"'",
               "tooltip": "'"$tooltip"'"
            }
            ' | jq -c
         '';
         exec-on-event = true;
         on-click = "makoctl mode -t dnd";
         interval = 1;
         return-type = "json";
      };

      "custom/separator#pipe" = {
         format = "|";
         interval = "once";
         tooltip = false;
      };

      "custom/separator#blank" = {
         format = " ";
         interval = "once";
         tooltip = false;
      };

      "group/ctl" = {
         modules = [
            "custom/separator#blank"
            "bluetooth"
            "network"
            "custom/separator#pipe"
            "cpu"
            "custom/separator#pipe"
            "memory"
            "custom/separator#pipe"
            "pulseaudio"
            #"custom/separator#pipe"
            #"battery"
         ];
         orientation = "inherit";
      };

      "wlr/taskbar" = {
         format = "{icon}";
         all-outputs = false;
         active-first = false;
         justify = "center";
         tooltip-format = "{name}";
         ignore-list = [ "wofi" ];
      };

      "hyprland/workspaces" = {
         format = "{icon}";
         format-icons = {
            active = "";
            default = "";
         };
         on-click = "activate";
         persistent-workspaces = {
            "1" = [ ];
            "2" = [ ];
            "3" = [ ];
            "4" = [ ];
            "5" = [ ];
         };
      };

      modules-center = [
         "wlr/taskbar"
      ];

      modules-left = [
         "custom/nixos"
         "hyprland/workspaces"
         "custom/notif_mode"
      ];

      modules-right = [
         "group/ctl"
         "clock#date"
         "clock#time"
      ];

      network = {
         format = "{icon}";
         format-disconnected = "󰤮";
         format-ethernet = "󰀂";
         format-icons = [ "󰤯" "󰤟" "󰤢" "󰤥" "󰤨" ];
         format-wifi = "{icon}";
         interval = 3;
         spacing = 1;
         tooltip-format-disconnected = "Disconnected";
         tooltip-format-ethernet = "⇣{bandwidthDownBytes}  ⇡{bandwidthUpBytes}";
         tooltip-format-wifi = "{essid} ({frequency} GHz)\n⇣{bandwidthDownBytes}  ⇡{bandwidthUpBytes}";
      };

      pulseaudio = {
         format = "{icon} {volume}%";
         format-icons = {
            default = [ "" " " " " ];
         };
         format-muted = "";
         on-click-right = "pamixer -t";
         scroll-step = 5;
         tooltip-format = "Playing at {volume}%";
      };

      tray = {
         icon-size = 12;
         spacing = 4;
      };

   };

  part_2 = /*css */ ''
      @define-color background rgba(34, 36, 54, 0.6);
      @define-color foreground rgba(200, 230, 255, 0.7);

      * {
         color: @foreground;
         border: none;
         border-radius: 5;/*25;*/
         min-height: 0;
         font-family: 'JetBrainsMono Nerd Font';
         font-size: 12px;
      }

      .modules-left {
         margin-left: 8px;
      }

      .modules-right {
         margin-right: 8px;
      }

      window#waybar {
         background-color: @background;
         transition-property: background-color;
         transition-duration: .5s;
         margin: 0;
         border-radius: 0;
      }

      window#waybar.empty #window {
         background: transparent;
         background-color: transparent;
         border: none;
         border-radius: 0;
         color: transparent;
         padding: 0;
         margin: 0;
      }

      #waybar.empty .modules-center {
         opacity: 0;
      }

      #workspaces {
         padding: 0px 5px;
         margin: 3.5 3.5px;
         border-radius: 5;/*16px;*/
         background-color: alpha(@foreground, 0.1);
         opacity: 0.95;
      }

      #workspaces button {
         all: initial;
         padding: 0 6px;
         margin: 0 1.5px;
         min-width: 9px;
      }

      #workspaces button.empty {
         opacity: 0.5;
      }

      #cpu, #battery, #memory, #pulseaudio, #custom-power {
         min-width: 12px;
         margin: 0 7.5px;
      }

      #taskbar button.active {
         background: alpha(@foreground, 0.3);
      }
      #taskbar button:hover {
         background: alpha(@foreground, 0.1);
      }

      #tray {
         background:alpha(@foreground, 0.0);
         border-radius: 5;/*16px;*/
         padding: 0px 5px;
         margin: 3.5 2px;
         margin-right: 1px;
      }

      #bluetooth {
         margin-right: 8px;
      }

      #network {
         margin-right: 9px;
      }

      /*#custom-expand-icon {
         margin-right: 10px;
      }*/

      tooltip {
         background: @background;
         border: 1px solid @foreground;
      }
      tooltip label {
         color: white;
      }


      #custom-update {
         font-size: 10px;
      }

      .hidden {
         opacity: 0;
      }

      #custom-lock, #clock, #mpris {
         font-weight: 800;
         background:alpha(@foreground, 0.1);
         border-radius: 5;/*16px;*/
         padding: 0px 5px;
         margin: 3.5 3.5px;
      }

      #custom-nixos {
         border-radius: 5;/*99px;*/
         margin:3px;
         padding-right:5px;
         padding-left: 1px;
      }

      #window {
         font-weight: 800;
         background:alpha(@foreground, 0.1);
         border-radius: 5;/*16px;*/
         padding: 0px 5px;
         margin: 3.5 2px;
      }

      #group-ctl, #group_ctl, #ctl {
         font-weight: 800;
         background:alpha(@foreground, 0.1);
         border-radius: 5;/*16px;*/
         padding: 0px 5px;
         margin: 3.5 2px;
      }

      #custom-notif_mode {
         font-weight: 800;
         border-radius: 5;/*16px;*/
         padding: 0px 5px;
         margin: 3.5 2px;
      }
  '';
}
