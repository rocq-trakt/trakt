{
  # Libraries
  lib,
  mkRocqDerivation,

  # Dependencies
  hierarchy-builder,
  mathcomp,
  micromega-plugin,
  rocq-core,
  rocq-elpi,
  stdlib,
}:

let
  micromega-plugin' = lib.overrideRocqDerivation rec {
    version = "1.1.2";
    release.${version}.hash =
      "sha512-7748ecf4d82be9f5596d3910412e430ab971faec6bfbf2c059af7800d24d87cf5cffe3e2f167c130c429532a6d52685d898c2a3c3c76176703e90f48f97df917";
  } micromega-plugin;

  pinned = {
    hierarchy-builder = hierarchy-builder.override {
      version = "1.10.4";
    };

    mathcomp = mathcomp.override {
      inherit (pinned) hierarchy-builder micromega-plugin;
      version = "2.6.0";
    };
  };
in

mkRocqDerivation rec {
  owner = "math-comp";
  repo = "mczify";

  pname = "zify";

  propagatedBuildInputs = [
    pinned.mathcomp
    stdlib
  ];

  preBuild = ''
    sed -i -e 's/coq_makefile/rocq makefile/g' Makefile
  '';

  version = "f11611e6f17c9152b05ad67aba26cc5c35b14fa0";
  release.${version}.sha256 = "sha256-PU72hc5iym3BeYFXgzuQ7OBmYWIxr+2MAiOHsAAcEhc=";
}
