(define-module (de wm hyprland)
  #:use-module (gnu)
  #:export (%wm-packages
            )
)

(define %wm-packages
  (map specification->package 
        '(
          "font-jetbrains-mono"
          "font-nerd-symbols"
          "xorg-server-xwayland"
          "hyprland"
          "hyprpaper"
          "hyprlock"
          "hypridle"
          "hyprsunset"
          "hyprpolkitagent"
          "bibata-cursor-theme"
          "brightnessctl"
          "playerctl"
          "waybar"
          "mako"
          "wl-clipboard"
          "grim"
          "slurp"
          "xdg-desktop-portal-hyprland"
          "foot")
))

