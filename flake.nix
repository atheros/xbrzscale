{
  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];
      perSystem =
        {
          config,
          self',
          inputs',
          pkgs,
          system,
          ...
        }:
        {
          packages.default = pkgs.stdenv.mkDerivation {
            pname = "xbrzscale";
            version = "1.8";
            src = ./.;

            buildInputs = with pkgs; [
              SDL2
              SDL2_image
            ];

            installPhase = ''
              mkdir -p $out/bin
              cp xbrzscale $out/bin/xbrzscale
            '';
          };
        };
    };
}
