{
  lib,
  inputs,
  pkgs,
  vimPlugins,
}: let
  inherit (vimPlugins) plenary-nvim;
  inherit (import ./utils.nix {inherit lib;}) buildPlugins getPluginSourcesFromInputs;
in
  buildPlugins {
    inherit (pkgs.vimUtils) buildVimPlugin;
    sources = getPluginSourcesFromInputs inputs;
  } {
    neonuget.dependencies = [plenary-nvim];
  }
