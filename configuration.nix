# NixOS configuration snippet for Zoho WorkDrive TrueSync
# Add these sections to your /etc/nixos/configuration.nix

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

  # Install xwayland-satellite for X11 app support on Wayland
  environment.systemPackages = with pkgs; [
    xwayland-satellite
  ];
}
