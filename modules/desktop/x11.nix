{
  services.xserver = {
    enable = true;
    autoRepeatDelay = 200;
    autoRepeatInterval = 35;

    displayManager.sessionCommands = ''
      xwallpaper --center --zoom ~/walls/raekwon.png
    '';
  };

  services.picom = {
    enable = true;
    backend = "glx";
    vSync = true;
    fade = true;
    fadeDelta = 5;
    fadeSteps = [ 0.03 0.03 ];

    activeOpacity = 1.0;
    inactiveOpacity = 1.0;
    menuOpacity = 0.9;
    opacityRules = [
      "85:class_g = 'Alacritty'"
    ];

    settings = {
      use-damage = true;
      unredir-if-possible = true;
      corner-radius = 0;
      frame-opacity = 0.7;
    };
  };
}
