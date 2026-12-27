{inputs, ...}: {
  imports = [
    inputs.noctalia.homeModules.default
    ./appearance.nix
    ./dock.nix
    ./shell.nix
    ./bar.nix
    ./plugins.nix
  ];
  programs.noctalia = {
    enable = true;

    settings = {
      audio = {
        enable_sounds = true;
        notification_sound = ../../../assets/notification.wav;
      };

      control_center = {
        shortcuts = [
          {type = "wifi";}
          {type = "bluetooth";}
        ];
      };

      lockscreen = {
        fingerprint = false;
      };

      notification = {
        history_retention_hours = 12;
      };
      wallpaper = {
        enabled = true;
        default.path = ../../../assets/background.png;
        transition_on_startup = true;
      };
    };
  };
}
