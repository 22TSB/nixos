{ pkgs, ... }:

{
  home.packages = with pkgs; [
    rofi
    xwallpaper
    scrot
    xclip
    waybar
    hyprpaper
    wl-clipboard
    pavucontrol
    brave
    librewolf
    networkmanager
    libreoffice
    hyprshot
    hyprpicker

    pcmanfm
    kdePackages.spectacle
    kdePackages.kio-extras
    qbittorrent
    gnome-calculator

    haskell-language-server
    xmobar

    (pkgs.symlinkJoin {
      name = "dolphin-wrapped";
      paths = [ pkgs.kdePackages.dolphin ];
      buildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/dolphin \
          --add-flags "-stylesheet \"data:text/css,QWidget { color: #c0caf5; }\""
      '';
    })
  ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "application/pdf" = [ "okularApplication_pdf.desktop" ];
    };
  };
}
