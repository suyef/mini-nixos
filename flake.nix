{
  description = "Minimal NixOS flake with Home Manager, Nixvim, Stylix, bspwm, sxbar, dmenu, and AI dev tools";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sxbar-src = {
      url = "github:uint23/sxbar";
      flake = false;
    };

    st-flexipatch-src = {
      url = "github:bakkeby/st-flexipatch";
      flake = false;
    };

    dmenu-flexipatch-src = {
      url = "github:bakkeby/dmenu-flexipatch";
      flake = false;
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      nixvim,
      stylix,
      sxbar-src,
      st-flexipatch-src,
      dmenu-flexipatch-src,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      user = "dev";
      stateVersion = "25.11";

      pkgs = import nixpkgs {
        inherit system;
        overlays = [ self.overlays.default ];
        config.allowUnfree = true;
      };

      mkHost =
        host:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit
              inputs
              user
              host
              stateVersion
              ;
          };

          modules = [
            {
              nixpkgs.overlays = [ self.overlays.default ];
              nixpkgs.config.allowUnfree = true;
            }

            stylix.nixosModules.stylix

            ./hosts/default/hardware-configuration.nix
            ./hosts/default/configuration.nix

            ./modules/nixos/minimal.nix
            ./modules/nixos/power.nix
            ./modules/nixos/networking.nix
            ./modules/nixos/x11.nix
            ./modules/nixos/theme.nix

            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "bak";
                extraSpecialArgs = {
                  inherit
                    inputs
                    user
                    stateVersion
                    ;
                };
                sharedModules = [
                  nixvim.homeModules.nixvim
                ];
                users.${user} = import ./home;
              };
            }
          ];
        };
    in
    {
      overlays.default = final: _prev: {
        iosevka-custom = final.callPackage ./pkgs/iosevka-custom.nix { };
        sxbar = final.callPackage ./pkgs/sxbar.nix { src = sxbar-src; };
        st = final.callPackage ./pkgs/st.nix { src = st-flexipatch-src; };
        dmenu = final.callPackage ./pkgs/dmenu.nix { src = dmenu-flexipatch-src; };
      };

      packages.${system} = {
        inherit (pkgs)
          iosevka-custom
          sxbar
          st
          dmenu
          ;
      };

      nixosConfigurations = rec {
        tpad = mkHost "tpad";
        default = tpad;
        minimal = mkHost "minimal";
        nixos = mkHost "nixos";
        tuna = mkHost "tuna";
      };

      devShells.${system} = {
        default = pkgs.mkShell {
          packages = with pkgs; [
            nixd
            nixfmt
            git
            uv
          ];
        };

        ai-python = pkgs.mkShell {
          packages = with pkgs; [
            python3
            uv
            ruff
            basedpyright
            stdenv.cc.cc.lib
            zlib
          ];
          LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [
            pkgs.stdenv.cc.cc.lib
            pkgs.zlib
          ];
        };
      };

      formatter.${system} = pkgs.nixfmt;
    };
}
