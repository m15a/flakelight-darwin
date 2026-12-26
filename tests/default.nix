# flakelight -- A Darwin module for flakelight
# Copyright (C) 2024 Calum MacRae <hi@cmacr.ae>
# Copyright (C) 2026 NACAMURA Mitsuhiro <m15@m15a.dev>
# SPDX-License-Identifier: MIT

{
  self,
  lib,
  pkgs,
  nix-darwin,
}:
let
  inherit (pkgs.stdenv.hostPlatform) system;
  eval = f: f.formatter.${system}.drvPath != null && f.checks.${system}.formatting.drvPath != null;
  check = name: test: root: {
    inherit name;
    value =
      assert lib.assertMsg ((f: eval f && test f) (self ./empty root)) "Test failed: ${name}";
      "";
  };

  hasTopLevel = hostname: f: f ? darwinConfigurations.${hostname}.config.system.build.toplevel;
in

builtins.listToAttrs [
  (check "call-flakelight-darwin" (f: f.test) { outputs.test = true; })

  (check "darwin-configurations" (hasTopLevel "test") (
    { lib, ... }: {
      darwinConfigurations.test = {
        system = "aarch64-darwin";
        modules = [ { system.stateVersion = 6; } ];
      };
    }
  ))

  (check "darwin-configurations-manual" (hasTopLevel "test") (
    { lib, ... }: {
      darwinConfigurations.test = nix-darwin.lib.darwinSystem {
        system = "aarch64-darwin";
        modules = [ { system.stateVersion = 6; } ];
      };
    }
  ))

  (check "darwin-module" (f: f ? darwinModules.default) { darwinModule = _: { }; })

  (check "darwin-modules" (f: f ? darwinModules.test) { darwinModules.test = _: { }; })
]
