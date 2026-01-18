# Zoho WorkDrive TrueSync on NixOS

A guide to running Zoho WorkDrive TrueSync on NixOS using nix-ld and XWayland.

## Overview

Zoho WorkDrive TrueSync is a proprietary file sync client that doesn't officially support NixOS. This guide provides the configuration needed to run it using:

- **nix-ld** - For dynamic library compatibility
- **xwayland-satellite** - For X11 app support on Wayland compositors (Niri, Sway, Hyprland, etc.)

## Prerequisites

- NixOS (tested on 24.05+)
- A Wayland compositor (Niri, Sway, Hyprland, etc.)
- `programs.xwayland.enable = true` in your NixOS config

## Installation

### 1. Download Zoho WorkDrive TrueSync

Download the Linux tarball from [Zoho WorkDrive Downloads](https://www.zoho.com/workdrive/desktop-sync.html):

```bash
cd ~/Downloads
tar -xzf ZohoWorkDriveTS.tar.gz
cd ZohoWorkDriveTS
bash ./installer
```

This installs the app to `~/.zohoworkdrivets/`.

### 2. Configure NixOS

Add the following to your `configuration.nix`:

```nix
{ config, pkgs, ... }:

{
  # Enable XWayland
  programs.xwayland.enable = true;

  # Enable nix-ld for running prebuilt binaries
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    # Core libraries
    zlib
    glib
    glibc
    openssl
    stdenv.cc.cc.lib
    fuse
    fuse3

    # Graphics
    libGL
    libdrm
    mesa

    # X11/XCB libraries
    libxkbcommon
    xorg.libX11
    xorg.libXext
    xorg.libXrender
    xorg.libxcb
    xorg.xcbutilwm
    xorg.xcbutilimage
    xorg.xcbutilkeysyms
    xorg.xcbutilrenderutil
    xorg.xcbutilcursor    # Required for Qt 6.5+
    xorg.libxshmfence
    xorg.libxkbfile
    xorg.libXcomposite
    xorg.libXdamage
    xorg.libXfixes
    xorg.libXrandr
    xorg.libXcursor
    xorg.libXi
    xorg.libXtst
    xorg.libXScrnSaver

    # Fonts & rendering
    fontconfig
    freetype

    # Audio
    libpulseaudio
    alsa-lib

    # System libraries
    dbus
    nss
    nspr
    expat
    cups
    krb5.lib
    libxcrypt-legacy

    # Wayland (for xdg-open to work)
    wayland

    # NOTE: Do NOT include qt6.qtbase or qt6.qtwayland
    # Zoho bundles its own PyQt6/Qt6 and they will conflict
  ];

  # Install xwayland-satellite for X11 app support
  environment.systemPackages = with pkgs; [
    xwayland-satellite
  ];
}
```

Rebuild your system:

```bash
sudo nixos-rebuild switch
```

### 3. Configure your Wayland compositor

Add `xwayland-satellite` to your compositor's startup.

#### For Niri (`~/.config/niri/config.kdl`):

```kdl
spawn-at-startup "xwayland-satellite"
```

#### For Sway (`~/.config/sway/config`):

```
exec xwayland-satellite
```

#### For Hyprland (`~/.config/hypr/hyprland.conf`):

```
exec-once = xwayland-satellite
```

### 4. Create the launcher script

Create `~/.local/bin/zoho-workdrive`:

```bash
#!/usr/bin/env bash
# Zoho WorkDrive TrueSync launcher for NixOS
# Uses nix-ld for library compatibility

BINPATH="$HOME/.zohoworkdrivets/bin"

if [ "$(id -u)" -eq 0 ]; then
    echo "Can't run as root/sudo user" >&2
    exit 1
fi

# Environment variables for the app
export OPENSSL_CONF="$BINPATH/openssl.cnf"
export QTWEBENGINE_CHROMIUM_FLAGS="--disable-gpu"
export QTWEBENGINE_DISABLE_SANDBOX=1
export QT_QPA_PLATFORM=xcb
export DISPLAY="${DISPLAY:-:0}"
export WAYLAND_DISPLAY="${WAYLAND_DISPLAY:-wayland-1}"

# Use nix-ld libraries
export LD_LIBRARY_PATH="$BINPATH/lib:$NIX_LD_LIBRARY_PATH:$LD_LIBRARY_PATH"

exec "$BINPATH/zohoworkdrivets" "$@"
```

Make it executable:

```bash
chmod +x ~/.local/bin/zoho-workdrive
```

### 5. Create desktop entry (optional)

Create `~/.local/share/applications/zoho-workdrive.desktop`:

```ini
[Desktop Entry]
Name=Zoho WorkDrive
Comment=Zoho WorkDrive TrueSync
Exec=/home/YOUR_USERNAME/.local/bin/zoho-workdrive
Icon=/home/YOUR_USERNAME/.zohoworkdrivets/bin/images/app_icon.png
Terminal=false
Type=Application
Categories=Network;FileTransfer;
Keywords=zoho;workdrive;sync;cloud;
StartupWMClass=zohoworkdrivets
```

Replace `YOUR_USERNAME` with your actual username.

## Usage

1. Make sure `xwayland-satellite` is running (it should auto-start with your compositor)
2. Run `zoho-workdrive` from terminal or click the desktop entry
3. Sign in through your browser when prompted

## Troubleshooting

### "could not connect to display"

Make sure `xwayland-satellite` is running:

```bash
ps aux | grep xwayland
```

If not running, start it:

```bash
xwayland-satellite &
```

### Qt platform plugin errors

If you see errors about xcb-cursor or Qt platform plugins:

1. Verify `xorg.xcbutilcursor` is in your nix-ld libraries
2. Make sure you rebuilt NixOS after adding the libraries
3. Check that `NIX_LD_LIBRARY_PATH` is set: `echo $NIX_LD_LIBRARY_PATH`

### Browser doesn't open on sign-in

Make sure `WAYLAND_DISPLAY` is set in the launcher script. This allows `xdg-open` to communicate with your native Wayland browser.

### Qt version mismatch / ImportError

Do NOT add `qt6.qtbase` or `qt6.qtwayland` to nix-ld libraries. Zoho bundles its own PyQt6/Qt6 and they will conflict with system Qt.

### App crashes with segfault

This can happen if Qt libraries conflict. Double-check that no Qt6 packages are in your nix-ld.libraries list.

## How it works

1. **nix-ld** provides a compatibility layer that makes the dynamic linker (`/lib64/ld-linux-x86-64.so.2`) available and supplies common system libraries

2. **xwayland-satellite** provides an X11 server (XWayland) that integrates with Wayland compositors, allowing X11-only apps like Zoho WorkDrive to run

3. The launcher script sets up the environment variables needed for the app to find its bundled libraries while also accessing system libraries through nix-ld

## Files

- `zoho-workdrive` - Launcher script
- `zoho-workdrive.desktop` - Desktop entry
- `configuration.nix` - Example NixOS configuration snippet

## Contributing

Feel free to open issues or PRs if you find improvements or fixes for other NixOS versions or compositors.

## License

The scripts and documentation in this repository are MIT licensed. Zoho WorkDrive itself is proprietary software owned by Zoho Corporation.

## Acknowledgments

- [nix-ld](https://github.com/Mic92/nix-ld) by Mic92
- [xwayland-satellite](https://github.com/Supreeeme/xwayland-satellite) by Supreeeme
