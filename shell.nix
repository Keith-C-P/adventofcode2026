{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  packages = with pkgs; [
    ghc
    cabal-install
    haskell-language-server
  ];

  shellHook = ''
    echo "Haskell AoC environment ready!"
    ghc --version
    cabal --version
  '';
}
