{
  description = ''
    What happens when you let someone hyperfixated with autumn and time travel
    make a NixOS config? You'll most likely end up with something overengineered
    like this.
    I mean, look at the name of my devices ;P

    I ditched home manager btw
  '';

  outputs = {
    self,
    nixpkgs,
    nixpkgsUnstable,
    ...
  } @ inputs: let
    systems = ["x86_64-linux" "aarch64-linux"];

    forAllSystems = nixpkgs.lib.genAttrs systems;

    pkgsFor = forAllSystems (arch:
      import nixpkgs {
        system = arch;
        config.allowUnfree = true;
      });

    pkgsUnstableFor = forAllSystems (arch:
      import nixpkgsUnstable {
        system = arch;
        config.allowUnfree = true;
      });

    mkSystem = hostName: arch: let
      pkgs = pkgsFor.${arch};

      pkgsUnstable = pkgsUnstableFor.${arch};

      frostix = inputs.frostix.packages.${arch};
    in
      nixpkgs.lib.nixosSystem {
        system = arch;
        specialArgs = {inherit inputs frostix pkgsUnstable;};
        modules = [
          {nixpkgs.pkgs = pkgs;}
          ./hosts/${hostName}/configuration.nix
          inputs.sops-nix.nixosModules.sops
        ];
      };
  in {
    formatter = forAllSystems (arch: pkgsFor.${arch}.alejandra);

    nixosModules = {
      default = ./modules/nixos/default-configuration.nix;
      desktop = ./modules/nixos/desktop;
      homix = ./third-party/homix.nix;
      shomy = ./users/shomy;
    };

    nixosConfigurations = let
      mk = hostName: arch: let
        base = mkSystem hostName arch;
      in {
        "${hostName}" = base;
        "${hostName}-ci" = base.extendModules {modules = [./modules/nixos/ci.nix];};
      };
    in
      mk "temporalcatalyst" "x86_64-linux"
      // mk "chronoshaven" "x86_64-linux"
      // mk "selene" "x86_64-linux";
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgsUnstable.url = "github:nixos/nixpkgs/nixos-unstable";

    flake-compat = {
      url = "https://git.lix.systems/lix-project/flake-compat/archive/main.tar.gz";
      flake = false;
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    secrets-flake.url = "git+ssh://git@git.kaerulabs.com/shomy/cryolite-secrets.git";

    # Third party repos
    frostix = {
      url = "github:shomykohai/frostix";
      inputs.nixpkgs.follows = "nixpkgsUnstable";
    };

    nix-cachyos-kernel = {
      url = "github:xddxdd/nix-cachyos-kernel/release";
    };

    aagl = {
      url = "github:ezKEa/aagl-gtk-on-nix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
