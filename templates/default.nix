# flakelight -- A Darwin module for flakelight
# Copyright (C) 2024 Calum MacRae <hi@cmacr.ae>
# SPDX-License-Identifier: MIT

rec {
  default = basic;
  basic = {
    path = ./basic;
    description = "Minimal flakelight-darwin flake.";
  };
  autoload = {
    path = ./autoload;
    description = ''
      Multi-host flakelight-darwin flake using directories.
    '';
  };
}
