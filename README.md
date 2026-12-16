# Minimal ThinkPad X201 NixOS Flake (Wayland + MangoWC + Stylix + Nixvim + AI Dev)

An ultra-minimal, pure-Wayland (zero Xorg, zero XWayland), battery- and memory-optimized NixOS Flake template tailored for a **ThinkPad X201** (Legacy BIOS, Intel Arrandale + Ironlake Gen 5).

---

## Architecture & ThinkPad X201 Choices

| Layer | Choice | Why |
| :--- | :--- | :--- |
| **Bootloader** | **GRUB** (Legacy BIOS) | Supports BIOS boot without an EFI `/boot` partition, with a custom `Wired MAGI` CRT theme and `Iosevka Custom` PF2 fonts |
| **Compositor** | **MangoWC** (`mangowm/mango`) | Small C dynamic tiling compositor (`tile`, `grid`, `monocle`) with smooth low-overhead animations, `blur = 0` for Ironlake GLES 2.0, XWayland off |
| **Terminal** | **`foot`** (`foot --server` + `footclient`) | Pure Wayland SHM (zero GPU context), `Iosevka Custom` ligatures, Sixel, scrollback, Stylix target |
| **Launcher** | **`tofi`** | ~4 MB C Wayland SHM, sharp `0px` dual-border CRT modal wired to Stylix |
| **Status Bar** | **`waybar`** | Minimal `0px` MAGI strip (`ext/workspaces`, memory, battery, clock) with relaxed polling |
| **Notifications & Lock** | **`mako`**, **`swaylock`**, **`swayidle`** + **`wlopm`** | Tiny C Wayland daemons with automatic display sleep on idle |
| **Login** | Direct TTY1 `exec mango` | Zero display manager RAM overhead |
| **Networking** | `iwd` + `systemd-networkd` + `resolved` | ~4 MB RAM total |
| **Power & Memory** | `TLP` (X201 `ondemand`/`powersave`, SATA DIPM, battery thresholds) + `powertop` + `zramSwap` + `earlyoom` | Tuned for 1st-gen Core + SATA SSD + Intel i915 FBC |
| **Theming** | **Stylix** (`Wired MAGI` Base16) | Diegetic 90s CRT / *Lain* / *Evangelion* MAGI palette across GRUB, TTY, MangoWC, Waybar, Foot, Tofi, Mako, Swaylock, Tmux, Fzf, and Neovim |
| **Editor & AI Dev** | **Nixvim** (`blink.cmp`, lazy LSP, `fzf-lua`, `oil`, `codecompanion`) + `claude-code`, `opencode`, `aider-chat`, `aichat`, `uv` | Zero idle background LLM daemons; on-demand `ai-python` dev shell |

---

## Layout

```text
.
├── flake.nix                            # Inputs (nixpkgs, home-manager, nixvim, stylix, mango), devShells
├── pkgs/
│   ├── grub-theme.nix                   # Custom Wired MAGI GRUB theme (PF2 fonts + CRT slices)
│   └── iosevka-custom.nix               # Custom Iosevka font build plan
├── hosts/default/
│   ├── configuration.nix                # GRUB Legacy BIOS boot, user, timezone, locale
│   └── hardware-configuration.nix       # Placeholder — replace on target machine
├── modules/nixos/
│   ├── minimal.nix                      # Stripped closure, ZRAM, earlyoom, journal caps, nix-ld
│   ├── power.nix                        # ThinkPad X201 TLP, powertop, SATA/i915 power params
│   ├── networking.nix                   # iwd + systemd-networkd + systemd-resolved
│   ├── wayland.nix                      # Pure Wayland, MangoWC, Ironlake i965 VA-API, PipeWire
│   └── theme.nix                        # Stylix Wired/MAGI Base16 theme, GRUB theme & fonts
└── home/
    ├── default.nix                      # Home Manager entry point & Stylix targets
    ├── desktop/                         # mango.nix, foot.nix, tofi.nix, waybar.nix, mako, swaylock
    ├── shell/                           # Minimal bash (TTY1 exec mango), tmux, git, direnv, fzf, rg, fd, xh
    ├── nixvim/                          # Nixvim IDE + CodeCompanion AI setup
    └── ai/                              # claude-code, opencode, aider-chat, aichat, uv, env template
```

---

## Quickstart on ThinkPad X201

1. **Customize defaults** in `flake.nix` (`user`, `stateVersion`) and `hosts/default/configuration.nix` (`boot.loader.grub.device`, `time.timeZone`).
2. **Replace the placeholder hardware config**:
   ```bash
   nixos-generate-config --show-hardware-config > hosts/default/hardware-configuration.nix
   ```
3. **Stage files & switch**:
   ```bash
   git add .
   sudo nixos-rebuild switch --flake .#x201
   ```
4. **Log in as `dev` on TTY1** — `mango` launches automatically.

---

## Keybindings

### Desktop (`MangoWC`)
| Shortcut | Action |
| :--- | :--- |
| `Super + Enter` | Open terminal (`footclient`) |
| `Super + d` | Application launcher (`tofi`) |
| `Super + Shift + a` | Launch OpenCode AI terminal |
| `Super + h/j/k/l` | Focus window |
| `Super + Shift + h/j/k/l` | Swap window |
| `Super + 1..6` / `Shift + 1..6` | Switch / move window to tag |
| `Super + t` / `g` / `m` | `tile` / `grid` / `monocle` dynamic layouts |
| `Super + s` / `f` | Toggle floating / fullscreen |
| `Super + q` | Close window |
| `Super + Shift + x` | Lock screen (`swaylock`) |
| `Super + Alt + r` / `q` | Reload / quit `mango` |
| `Print` / `Super + Print` | Full / region screenshot to Wayland clipboard |

### Neovim (Leader = `Space`)
| Shortcut | Action |
| :--- | :--- |
| `<leader>ac` / `ai` / `aa` | CodeCompanion AI Chat / Inline Edit / Actions |
| `<leader>ff` / `fg` / `fb` | Find files / live grep / buffers (`fzf-lua`) |
| `-` | Open directory buffer (`oil.nvim`) |
| `gd` / `gr` / `K` / `<leader>rn` / `ca` | LSP definition / references / hover / rename / code actions |
