{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    # Racket
    racket

    # Haskell
    ghc
    cabal-install
    haskell-language-server
  ];

  shellHook = ''
    echo "🎄 Welcome to the Advent of Code dev environment! 🎄"
    echo "Racket version: $(racket --version)"
    echo "GHC version: $(ghc --version)"
  '';
}
