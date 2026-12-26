{
  inputs = {
    flakelight.url = "github:nix-community/flakelight";
    flakelight-darwin.url = "github:m15a/flakelight-darwin";
  };
  outputs =
    { flakelight, flakelight-darwin, ... }@inputs:
    flakelight ./. {
      inherit inputs;
      imports = [ flakelight-darwin.flakelightModules.default ];
    };
}
