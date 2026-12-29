{
  description = "apigap の開発環境 (Go と go-task)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    # nixpkgs の Go が修正版に追いつくまでの差し替え。版と sha256 は gh-manage の nix/patch-go にある
    patch-go.url = "github:usadamasa/gh-manage?dir=nix/patch-go";
  };

  outputs =
    { nixpkgs, patch-go, ... }:
    let
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShellNoCC {
          packages = [
            # go.mod の go 行と同じ系列。ずれたら GOTOOLCHAIN=local で即座に失敗させる
            (patch-go.lib.patchGo pkgs pkgs.go_1_27)
            pkgs.go-task
          ];
          env.GOTOOLCHAIN = "local";
        };
      });
    };
}
