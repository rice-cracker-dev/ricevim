{lib}: let
  inherit (lib) pipe filterAttrs mapAttrs;
in {
  buildPlugins = {
    sources,
    buildVimPlugin,
  }: attrs:
    mapAttrs (name: src:
      buildVimPlugin ({
          inherit name src;
        }
        // (attrs.${name} or {})))
    sources;

  getPluginSourcesFromInputs = pins:
    pipe pins._meta [
      (filterAttrs (_: pin: (pin ? group) && pin.group == "plugin"))
      (mapAttrs (name: _: pins.${name}))
    ];
}
