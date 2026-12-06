<div align="center">

# nixos-config

**the system half of my rice**

The NixOS flake behind my desktop. The shell itself, with the bar, panels and everything you
actually see, lives in **[najm-shell](https://github.com/ttherealdev/najm-shell)**.

</div>

---

This is my one machine, set up the way I like it: Hyprland, greetd with tuigreet, PipeWire,
Bluetooth, gaming, printing, and everything [najm](https://github.com/ttherealdev/najm-shell)
needs to run. It's NixOS unstable with home-manager and sops-nix.

Feel free to steal pieces. I'd copy modules out of it rather than switch to the whole thing,
since it's built around my hardware.

## Layout

```
flake.nix                    inputs + the one host
hosts/nixos/                 hardware-configuration.nix and host settings
modules/nixos/
├── boot.nix                 bootloader, kernel
├── desktop.nix              Hyprland, greetd + tuigreet
├── najm-shell.nix           fonts and Qt bits the shell needs (Inter, Material Symbols, …)
├── packages.nix             system packages, quickshell included
├── audio.nix                PipeWire
├── bluetooth.nix
├── networking.nix
├── gaming.nix
├── printing.nix             HP printing and scanning
├── performance.nix
├── nix-settings.nix         flakes, cache, store dedupe
├── secrets.nix              sops-nix
└── users.nix
modules/home/anas/           home-manager: terminal tools, Neovim deps, cursor, Obsidian
secrets/                     sops-encrypted, useless without my key
```

## Using it

```sh
git clone https://github.com/ttherealdev/nixos-config
cd nixos-config
```

Before you rebuild, change these:

1. **`hosts/nixos/hardware-configuration.nix`**: replace it with yours
   (`nixos-generate-config --show-hardware-config`).
2. **The username.** It's `anas` in `flake.nix`, `modules/nixos/users.nix` and
   `modules/home/anas/`.
3. **Secrets.** `secrets/secrets.yaml` is encrypted to my age key. Delete
   `./secrets.nix` from `modules/nixos/default.nix`, or set up your own with sops.

Then:

```sh
sudo nixos-rebuild switch --flake .#nixos
```

## Getting the shell on top

This config installs everything najm needs (Hyprland, Quickshell, fonts, terminal tools)
but not najm itself. Its configs stay editable and follow your wallpaper's colours, which
wouldn't work if they were baked into the Nix store. After the rebuild:

```sh
git clone https://github.com/ttherealdev/najm-shell ~/najm
~/najm/install.sh
```

## Inputs

| | |
|---|---|
| [nixpkgs](https://github.com/NixOS/nixpkgs) | unstable |
| [home-manager](https://github.com/nix-community/home-manager) | user packages and dotfiles |
| [sops-nix](https://github.com/Mic92/sops-nix) | secrets |
| [zen-browser](https://github.com/0xc000022070/zen-browser-flake) | browser |
| [strata](https://github.com/lgse/strata) | file manager (pinned on its own nixpkgs, it takes ~20 min to build) |
| [nix-obsidian-extensions](https://github.com/karaolidis/nix-obsidian-extensions) | Obsidian plugins and themes |
| [m3shapes](https://github.com/soramanew/m3shapes) | Material 3 shapes for QML |

## AI use

I have used AI to help me develop this config (low usage, I wrote a lot of it myself).

## License

[MIT](LICENSE). Take whatever you want.

---

<div align="center">
<sub>made by <a href="https://github.com/ttherealdev">TheRealDev</a> · the shell: <a href="https://github.com/ttherealdev/najm-shell">najm-shell</a></sub>
</div>
