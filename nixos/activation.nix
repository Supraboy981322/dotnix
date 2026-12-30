{ pkgs, ... }:
{
  createDirs = /* bash */ ''
    mkdir -p "/home/super/IMG" 1>&2
    #ln -sfn "/home/super/Pictures/Screenshots" "/home/super/IMG/Screens" 1>&2

    for d in \
      "/home/super/"{machines,projects,assignments} \
      "/home/super/tmp/moreTmp" \
      "/home/super/.cache/vim/"{swap,backup,undo}
    do
      mkdir -p "$d" 1>&2
      chown super:users -R "$d" 1>&2
    done
    #mkdir -p \
    #    "/home/super/machines" \
    #    "/home/super/tmp/moreTmp" \
    #    "/home/super/projects" \
    #    "/home/super/assignments" \
    #    "/home/super/.cache/vim/"{swap,backup,undo} \
  '';

  #fetches latest version of yt-dlp from GitHub (newer than nixpkgs unstable)
  #get_latest_yt-dlp = /* bash */ ''
  #  ${pkgs.curl}/bin/curl -L \
  #      https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp \
  #      -o /home/super/scripts/yt-dlp 1>&2
  #  chmod a+rx /home/super/scripts/yt-dlp 1>&2
  #'';

  #can't be bothered to make a flake for these
    #install_unversioned_go_pkgs = /* bash */ ''
    #  export HOME="/home/super"
    #  export GOPATH="/home/super/go"
    #  export PATH=$PATH:${pkgs.gcc}/bin:${pkgs.busybox}/bin:${pkgs.go}/bin
    #  go_pkg_urls=(
    #    "github.com/Supraboy981322/d/src/d"
    #    "github.com/Supraboy981322/misc-scripts/strip_ansi"
    #    "github.com/Supraboy981322/misc-scripts/bytes_to_human"
    #  )
    #  printf "installing go packages...\n" 1>&2
    #  for url in "''${go_pkg_urls[@]}"; do
    #    printf "\t%s\n" "$url" 1>&2
    #    go install $url@latest 2>&1 | sed 's/^/\t\t/g' 1>&2
    #  done
    #'';

  install_hyprland_lua_libs = /* bash */ ''
    declare lib_dir="/home/super/.config/hypr/libs"
    if ! [ -d "$lib_dir" ]; then
      mkdir -p "$lib_dir"
      chown -R super:users "$lib_dir"
    fi
    ${pkgs.wget}/bin/wget -q \
      "https://raw.githubusercontent.com/rxi/json.lua/refs/heads/master/json.lua" \
      -O "$lib_dir/json.lua"
    chown -R super:users "$lib_dir"
  '';
}
