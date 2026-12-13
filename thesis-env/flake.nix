{
  inputs.nixpkgs.url = "nixpkgs";
  outputs = {nixpkgs, ...}: let
    pkgs = nixpkgs.legacyPackages.x86_64-linux;
    tex = pkgs.texliveFull;
  in {
    devShells.x86_64-linux.default = pkgs.mkShell {
      packages = [tex pkgs.texlab pkgs.chktex pkgs.tex-fmt pkgs.zathura];
    };
  };
}
