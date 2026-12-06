{
  description = "ricevim";

  nixConfig = {
    extra-substituters = [
      "https://cache.ricec.dev"
    ];
    extra-trusted-public-keys = [
      "cache.ricec.dev:tY06RvnGTyzF7Wr69+jnJrDzEeCyPvAjUtHbEtJBWuI="
    ];
  };

  outputs = {self, ...} @ args: let
    inputs = (import ./.tack) {overrides = args.tackOverrides or {};};
    inherit (inputs) flake-parts;
  in
    flake-parts.lib.mkFlake {
      inherit inputs;
      self = self // {inherit inputs;};
    } {
      imports = [./parts];
    };
}
