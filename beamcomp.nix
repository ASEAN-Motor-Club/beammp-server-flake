{
  pkgs,
  lib,
  version,
}: let
  # The release tag is "v0.11.0" but the asset drops the leading "v":
  # BeamComp-0.11.0.zip. Getting this wrong fails at build time with a 404.
  assetVersion = lib.removePrefix "v" version;
  src = pkgs.fetchzip {
    url = "https://github.com/ReneKnap/BeamComp/releases/download/${version}/BeamComp-${assetVersion}.zip";
    hash = "sha256-dq00f4FZpk75P5CdpjvaBm9ccko/wHalZhF8jkHliBU="; # v0.11.0
    # The release zip has five top-level entries (README/COMMANDS/CHANGELOG/
    # LICENSE/Resources), so fetchzip must not try to strip a single root.
    stripRoot = false;
  };
in {
  inherit src;
  # The mod BeamMP hands to every joining player.
  clientZip = "${src}/Resources/Client/BeamComp.zip";
  # The server-side plugin directory (main.lua + envelope.lua + data files).
  serverDir = "${src}/Resources/Server/BeamComp";
  # Club state, not shipped defaults: seeded once at first install and never
  # overwritten afterwards. BeamComp's own update notes require these four to
  # survive an update (grids and saved setups are authored in-game, car lists
  # and the config are hand-edited).
  stateFiles = [
    "beamcomp.config.ini"
    "beamcomp.carlists.ini"
    "beamcomp.grids.json"
    "beamcomp.presets.json"
  ];
}
