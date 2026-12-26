{
  inputs.flakelight-darwin.url = "github:m15a/flakelight-darwin";

  outputs =
    { flakelight-darwin, ... }:
    flakelight-darwin ./. {
      darwinConfigurations.example = {
        system = "aarch64-darwin";
        modules = [ { system.stateVersion = 6; } ];
      };
    };
}
