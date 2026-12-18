{
   description = "nix flakes suck";

   inputs = {
      nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

      zig_overlay.url = "github:mitchellh/zig-overlay";

      nixpkgs-unstable = {
         url = "github:NixOS/nixpkgs/nixos-unstable";
      };

      vpn-confinement = {
         url = "github:Maroka-chan/VPN-Confinement";
      };

      home-manager = {
         url = "github:nix-community/home-manager";
         inputs.nixpkgs.follows = "nixpkgs";
      };

      nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

      intInfo = {
         url = "github:Supraboy981322/misc-scripts?dir=intInfo";
         inputs.nixpkgs.follows = "nixpkgs";
      };

      dir_size = {
         url = "github:Supraboy981322/misc-scripts?dir=dir_size";
         inputs.nixpkgs.follows = "nixpkgs";
      };

      view_prog = {
         url = "github:Supraboy981322/misc-scripts?dir=view";
         inputs.nixpkgs.follows = "nixpkgs";
      };

      prog_launcher = {
         url = "git+https://codeberg.org/keaper/prog_launcher";
         inputs.nixpkgs.follows = "nixpkgs";
      };

      random = {
         url = "github:Supraboy981322/misc-scripts?dir=random";
         inputs.nixpkgs.follows = "nixpkgs";
      };

      compression-defeater-2000 = {
         url = "github:Supraboy981322/misc-scripts?dir=compression_defeater_2000";
         inputs.nixpkgs.follows = "nixpkgs";
      };

      raddebugger = {
         url = "path:./flakes/raddebugger";
         inputs.nixpkgs.follows = "nixpkgs";
      };

      log = {
         url= "git+file:///home/super/projects/log";
         inputs.nixpkgs.follows = "nixpkgs";
      };

      #nixpkgs-xr.url = "github:nix-community/nixpkgs-xr";
   };

   outputs = {
      self,
      nixpkgs,
      nix-flatpak,
      zig_overlay,
      home-manager,
      vpn-confinement,
      nixpkgs-unstable,
      intInfo,
      dir_size,
      prog_launcher,
      random,
      view_prog,
      raddebugger,
      log,
      compression-defeater-2000,
      #nixpkgs-xr,
      ...
   } @ inputs:
      let
         lib = nixpkgs.lib;

         system = "x86_64-linux";

         #zig = zig.packages.${system}.default;

         pkgs = nixpkgs.legacyPackages.${system};

         pkgsUnstable = import nixpkgs-unstable {
            inherit system;
            config.allowUnfree = true;
         };

         specialArgs = {
            inherit inputs;
            inherit zig_overlay;
            pkgs-unstable = pkgsUnstable;
         };

         nixosConfig = { configPath, useUnstable ? false }:
            let
               nixpkgsSrc = if useUnstable then nixpkgs-unstable else nixpkgs;
            in
               nixpkgsSrc.lib.nixosSystem {
                  modules = [ configPath ];
               };

      in {

         homeConfigurations.myuser = home-manager.lib.homeManagerConfiguration {
            pkgs = nixpkgs.legacyPackages.x86_64-linux;
            modules = [
               ./home.nix
               ./configs/hyprland.nix
            ];
         };

         nixpkgs.overlays = [
            (final: prev: { zig = zig_overlay.packages.${system}.default; })
         ];

         nixosConfigurations.keepernix = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            modules = [
               {
                  environment.systemPackages = (with pkgs; [
                     # may put something here at some point
                  ]) ++ (with nixpkgs-unstable; [
                     zig_overlay.packages.${system}.default
                  ]);
               }

               ./configuration.nix

               #nixpkgs-xr.nixosModules.nixpkgs-xr
               nix-flatpak.nixosModules.nix-flatpak
               vpn-confinement.nixosModules.default

               home-manager.nixosModules.home-manager {
                  home-manager = {
                     useGlobalPkgs = true;
                     useUserPackages = true;
                     users.super = import ./home.nix;
                  };
               }

               ({ pkgs, ... }: {
                  nixpkgs.overlays = [

                     (final: prev: {
                        zig = zig_overlay.packages.${system}.default;
                     })

                     #(f: p: {
                     #   libbluray = p.libbluray.override {
                     #      withAACS = true;
                     #      withBDplus = true;
                     #   };
                     #})

                     (f: p: {
                        pythonPackagesExtensions = p.pythonPackagesExtensions ++ [(p-f: p-p: {
                           inline-snapshot = p-p.inline-snapshot.overridePythonAttrs (o: {
                              doCheck = false;
                           });
                        })];
                     })

                  ];
               })
            ];
            specialArgs = {
               pkgs-unstable = nixpkgs-unstable.legacyPackages.x86_64-linux;
               inherit inputs;
               inherit zig_overlay;
               inherit nixpkgs-unstable;
               #inherit zig_0_15;
            };
         };
      };
}
