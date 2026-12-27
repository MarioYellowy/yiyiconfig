{...}: {
  programs.noctalia.settings = {
    bar = {
      default = {
        background_opacity = 0.5;
        font_family = "JetBrainsMono Nerd Font";
        widget_spacing = 5;
        capsule = true;
        start = ["workspaces" "cpu" "media"];
        end = ["tray" "clipboard" "notifications" "control-center" "session"];
        margin_edge = 5;
        margin_ends = 20;
        thickness = 35;
      };
    };
    widget = {
      clock = {
        format = "{:%A} - {:%I:%M %p}";
      };
      media = {
        rotate_album_art = true;
      };
    };
  };
}
