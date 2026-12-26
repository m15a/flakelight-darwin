# flakelight-darwin

A [nix-darwin] module for [flakelight].
Originally created by [@cmacrae], updated by [@gkze] and [@m15a].

## About

This module integrates [nix-darwin] into your [flakelight] project.
Similarly to `nixosConfigurations` and `nixosModules` available in
flakelight, you can configure `darwinConfigurations` and `darwinModules` on
Darwin.

## Getting Started

There are two [example templates](./templates) provided.

### [`basic`](./templates/basic)

A minimal example Darwin system declaration, directly in `flake.nix`.

Instantiate your own with:

```bash
nix flake init -t github:m15a/flakelight-darwin
```

### [`autoload`](./templates/autoload)

An example configuration comprised of multiple Darwin system declarations,
importing an `example` module, represented in a directory structure:

```text
.
├── flake.nix
└── nix
    ├── darwin
    │   ├── host1
    │   │   ├── configuration.nix
    │   │   └── default.nix
    │   └── host2
    │       ├── configuration.nix
    │       └── default.nix
    └── darwinModules
        └── example.nix
```

Instantiate your own with:

```bash
nix flake init -t github:m15a/flakelight-darwin#autoload
```

## Options

### `darwinConfigurations`

Set your Darwin system outputs in this attribute set, just like
[`nixosConfigurations`][nixos-configurations] for NixOS system outputs.

Each member of this attribute set should be:

- A set of `nix-darwin.lib.darwinSystem` arguments
- A result of calling `nix-darwin.lib.darwinSystem`
- A function that takes `moduleArgs` and returns one of the above

Moreover, flakelight auto-loads Darwin configurations from Nix files under
`$NIX_DIR/darwin/`, where [`$NIX_DIR` is `./nix` by default][nixDir].

**Example:**

```nix
{
  inputs.flakelight-darwin.url = "github:m15a/flakelight-darwin";

  outputs = { flakelight-darwin, ... }:
    flakelight-darwin ./. {
      darwinConfigurations.example = {
        system = "aarch64-darwin";
        modules = [{ system.stateVersion = 6; }];
      };
    };
}
```

Alternatively, you can do the same by putting the code below in
`./nix/darwin/example.nix`:

```nix
{
  system = "aarch64-darwin";
  modules = [{ system.stateVersion = 6; }];
}
```

### `darwinModules`

Set your Darwin module outputs in this attribute set, just like
[`nixosModules`][nixos-modules] for NixOS module outputs.
Like `nixosModule`, the `darwinModule` attribute is set as
`darwinModules.default`.

Moreover, flakelight auto-loads Darwin modules from Nix files under
`$NIX_DIR/darwinModules/`, where [`$NIX_DIR` is `./nix` by default][nixDir].

**Example:**

```nix
{
  # ...

  outputs = { flakelight-darwin, ... }:
    flakelight-darwin ./. {
      darwinModules.example = ./modules/example.nix;
    };
}
```

Alternatively, you can do the same by moving `./modules/example.nix` to
`./nix/darwinModules/example.nix`.

## Using with other flakelight modules

You can combine this module with other flakelight modules.
An example with [flakelight-treefmt]:

```nix
{
  inputs = {
    flakelight-treefmt.url = "github:m15a/flakelight-treefmt";
    flakelight-darwin.url = "github:m15a/flakelight-darwin";
  };

  outputs =
    { flakelight-treefmt, flakelight-darwin, ... }:
    flakelight-treefmt ./. {
      imports = [ flakelight-darwin.flakelightModules.default ];
      # ...
    };
}
```

## License

[The MIT License](LICENCE).

[@cmacrae]: https://github.com/cmacrae
[@gkze]: https://github.com/gkze
[@m15a]: https://github.com/m15a
[flakelight]: https://github.com/nix-community/flakelight
[flakelight-treefmt]: https://github.com/m15a/flakelight-treefmt
[nix-darwin]: https://github.com/nix-darwin/nix-darwin
[nixDir]: https://github.com/nix-community/flakelight/blob/master/API_GUIDE.md#nixdir
[nixos-configurations]: https://github.com/nix-community/flakelight/blob/master/API_GUIDE.md#nixosconfigurations
[nixos-modules]: https://github.com/nix-community/flakelight/blob/master/API_GUIDE.md#nixosmodules-homemodules-and-flakelightmodules
