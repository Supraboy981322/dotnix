{ pkgs, config, home-manager, pkgs-unstable, ... }:
{

   services.monado = {
      enable = true;
      defaultRuntime = true;
   };

   services.wivrn = {
      enable = true;
      openFirewall = true;
      autoStart = true;
   };

   systemd.user.services.monado.environment = {
      STEAMVR_LH_ENABLE = "1";
      XRT_COMPOSITOR_COMPUTE = "1";
      IPC_EXIT_ON_DISCONNECT = "1";
   };

   programs.steam.package = pkgs.steam.override {
      extraProfile = ''
         # Allows Monado to be used
         export PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES=1
      '';
   };

   ## kernel patch for async re projection
   ## only works on AMD videocards
   ## can be removed if you don't want to recompile your kernel
   #boot.kernelPatches = [{
   #   name = "amdgpu-ignore-ctx-privileges";
   #   patch = pkgs.fetchpatch {
   #      name = "cap_sys_nice_begone.patch";
   #      url = "https://github.com/Frogging-Family/community-patches/raw/master/linux61-tkg/cap_sys_nice_begone.mypatch";
   #      hash = "sha256-Y3a0+x2xvHsfLax/uwycdJf3xLxvVfkfDVqjkxNaYEo=";
   #   };
   #}];

   # OpenXR discovery
   home-manager.users."super" = {
      xdg.configFile = {
         "openxr/1/active_runtime.json".source = "${config.services.monado.package}/share/openxr/1/openxr_monado.json";
         "openvr/openvrpaths.vrpath".text = builtins.toJSON {
            config = [ "${config.home-manager.users."super".xdg.dataHome}/Steam/config" ];
            external_drivers = null;
            jsonid = "vrpathreg";
            log = [ "${config.home-manager.users."super".xdg.dataHome}/Steam/logs" ];
            runtime = [ "${pkgs.opencomposite}/lib/opencomposite" ];
            version = 1;
         };
      };
      home.file.".local/share/monado/hand-tracking-models".source = pkgs.fetchgit {
         url = "https://gitlab.freedesktop.org/monado/utilities/hand-tracking-models";
         sha256 = "sha256-x/X4HyyHdQUxn3CdMbWj5cfLvV7UyQe1D01H93UCk+M=";
         fetchLFS = true;
      };
   };

   environment.systemPackages = [
      # provides hello_xr for testing VR
      pkgs.openxr-loader
   ];
}
