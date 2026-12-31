
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    minesddm = {
      url = "github:Davi-S/sddm-theme-minesddm/development";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    clip-organizer = {
      url = "github:Lxghtend/clip-organizer/golang-hyprland";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    clip-organizer-niri = {
      url = "github:Lxghtend/clip-organizer/golang-niri";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    kopuz.url = "github:Kopuz-org/kopuz/";
    # niri-scratchpad.url = "github:gvolpe/niri-scratchpad";
    waybar-mic-monitor = {
      url = "github:Lxghtend/waybar-mic-monitor";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    replay-notify = {
      url = "github:Lxghtend/replay-notify";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    tsugi = {
      url = "github:Lxghtend/tsugi";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    luciole.url = "github:noctalia-dev/luciole";
    nib.url = "github:manic-systems/nib";
  };

  outputs = {
    nixpkgs,
    nixpkgs-unstable,
    home-manager,
    minesddm,
    clip-organizer,
    clip-organizer-niri,
    kopuz,
    # niri-scratchpad,
    waybar-mic-monitor,
    replay-notify,
    tsugi,
    luciole,
    nib,
    ...
  }:
  let
    system = "x86_64-linux";
    clip-organizer-pkg = clip-organizer.packages.${system}.default;
    clip-organizer-niri-pkg = clip-organizer-niri.packages.${system}.default;
    # niri-scratchpad-pkg = niri-scratchpad.packages.${system}.default;
    waybar-mic-monitor-pkg = waybar-mic-monitor.packages.${system}.default;
    replay-notify-pkg = replay-notify.packages.${system}.default;
    tsugi-pkg = tsugi.packages.${system}.default;
  in {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
        minesddm.nixosModules.default
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = {
            pkgs-unstable = nixpkgs-unstable.legacyPackages.${system};
            inherit
              clip-organizer-pkg
              clip-organizer-niri-pkg
              # niri-scratchpad-pkg
              waybar-mic-monitor-pkg
              replay-notify-pkg
              tsugi-pkg;
          };

          home-manager.users.ethan = import ./home.nix;
          home-manager.users.root = {
            imports = [ ./modules/nvim ];
            home.stateVersion = "26.05";
          };

          nix.settings = {
            substituters        = [ "https://kopuz.cachix.org" ];
            trusted-public-keys = [ "kopuz.cachix.org-1:J2X3AnAYhKTJW5S3aCLoA1ckonQXVNZMQvhZA0YAufw=" ];
          };
          environment.systemPackages = [ kopuz.packages.${system}.default luciole.packages.${system}.default nib.packages.${system}.default ];
        }
      ];
    };
  };
}
