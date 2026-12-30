{ pkgs, inputs, nixpkgs-unstable, ... }:

# NOTE:
#   I have a lot of packages, so
#      I put them in a separate file

let
   unstable = import <nixos-unstable> {
      config = { allowUnfree = true; };
   };

   # fixes some graphical problems I have
   nixgl = import (
      builtins.fetchTarball
            "https://github.com/nix-community/nixGL/archive/main.tar.gz"
   ) { inherit pkgs; };

   # browsers preconfigured to my liking
   browsers = import ./browsers.nix;

   input = name:
      inputs."${name}".packages.${builtins.currentSystem};
   from_inputs = name:
      inputs."${name}".packages.${builtins.currentSystem}.default;
   each_input = packages: pkgs.lib.forEach packages from_inputs;
in {
   # standard packages
   environment.systemPackages = (with pkgs; [

      go
      gh
      sd
      jq
      fd
      xz
      bc
      nh
      pv
      m4

      c3c
      gdb
      bat
      tea
      gdm
      git
      SDL
      eza
      wev
      lua
      zip
      bun
      gcc
      vlc
      gmp
      jpm

      ddgr
      perf
      cmus
      mame
      cc65
      mgba
      wine
      eden
      mpfr
      odin
      wget
      fasm
      vala
      btop
      awww
      mesa
      wofi
      nmap
      file
      zlib
      ruby
      iamb
      gimp
      mako
      glib
      nasm
      zpaq
      sdl3
      SDL2
      less
      gtk4

      wayvr
      fasmg
      caddy
      libXi
      delta
      mesen
      gleam
      cmake
      rustc
      cargo
      socat
      samba
      glibc
      loupe
      libva
      unzip
      sshfs
      meson
      xonsh
      hplip
      brave
      kitty
      nitch
      clang
      ocaml
      janet

      rlwrap
      yt-dlp
      stella
      wine64
      waybar
      brotli
      nodejs
      gradle
      libgcc
      dialog
      xrandr
      sdlpop
      zenity
      libdrm
      libcap
      waybar
      docker
      espeak
      mbrola
      podman
      libX11
      stdenv
      gnutar

      apotris
      ataripp
      libvirt
      freerdp
      udiskie
      udisks2
      ripgrep
      xdotool
      python3
      gparted
      gnumake
      wayland
      openvpn
      ryubing
      discord

      aseprite
      keystone
      zig_0_16
      zls_0_16
      usbutils
      qrencode
      prettier
      luarocks
      libglvnd
      obsidian
      hyprshot
      hyprland
      hyprlang
      iproute2
      curl.dev
      zlib.dev
      inkscape
      libglvnd
      qemu_kvm
      quickemu

      qemu_full
      fira-code
      html-tidy
      highlight
      html-tidy
      stdenv.cc
      spice-gtk
      glibc.dev
      libnotify
      nfs-utils
      hyprutils
      libXrandr
      sdbus-cpp
      hyprpaper
      playerctl
      libnotify
      libxcrypt
      alacritty
      fastfetch
      distrobox

      streamlink
      galculator
      rpi-imager
      alsa-utils
      libX11.dev
      hyprpicker
      libXcursor
      pkg-config
      proton-vpn

      libva-utils
      chatterino2
      pavucontrol
      protonup-qt
      forgejo-cli
      clang-tools
      tree-sitter
      openssl.dev
      tor-browser
      imagemagick
      libglibutil
      libXinerama
      qbittorrent

      protontricks
      kodi-wayland
      umu-launcher
      virt-manager
      supertuxkart
      glibc.static
      wl-clipboard
      libxkbcommon

      mbrola-voices
      brightnessctl
      cascadia-code
      prismlauncher
      android-tools

      #libbluray-full
      signal-desktop
      bibata-cursors
      coreutils-full
      qt5.qtbase.dev
      proton-vpn-cli
      netcat-openbsd

      hyprpolkitagent
      mullvad-browser
      element-desktop
      wireguard-tools
      github-linguist

      kdePackages.kate

      kdePackages.qtsvg
      wayland-protocols

      adwaita-icon-theme
      hyprland-protocols

      nerd-fonts._0xproto
      kdePackages.dolphin
      hyprwayland-scanner
      lua52Packages.cjson
      lua51Packages.cjson
      lua55Packages.cjson
      luajitPackages.cjson

      nerd-fonts.fira-code
      lua52Packages.luasec
      gnome-system-monitor
      vala-language-server
      kdePackages.gwenview
      kdePackages.kdenlive
      kdePackages.kio-fuse

      kdePackages.kio-extras
      noto-fonts-color-emoji

      nerd-fonts.symbols-only
      coreboot-toolchain.i386
      lua52Packages.luasocket
      nixgl.auto.nixGLDefault

      kdePackages.kde-cli-tools
      nerd-fonts.jetbrains-mono
      gsettings-desktop-schemas

      nerd-fonts.droid-sans-mono
      wine64Packages.waylandFull

      wineWow64Packages.waylandFull

      # "overrides"
      (pkgs.ffmpeg-full.override {
         withUnfree = true;
      })

      (pkgs.lutris.override   {
         extraLibraries = pkgs: [ ];
         extraPkgs = pkgs: [
            winetricks
            wineWow64Packages.stagingFull
         ];
      })

      (mpv.override {
         scripts = with pkgs.mpvScripts; [ vr-reversal ];
      })

   ]) ++ [
      browsers.firefox.re-wrapped
      (input "log").client
   ] ++ (each_input [
      "intInfo"
      "dir_size"
      "prog_launcher"
      "view_prog"
      "random"
      "raddebugger"
      "compression-defeater-2000"
   ]);

   #services.flatpak = {
   #   enable = true;
   #   update.auto.enable = true;
   #   packages = [ "com.valvesoftware.Steam" ];
   #};
}
