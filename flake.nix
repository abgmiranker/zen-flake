{
  description = "Zen Browser";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.stdenv.mkDerivation rec {
        pname = "zen-browser";
        version = "1.17.11b"; # Update this to match the latest release

        src = pkgs.fetchurl {
          url = "https://github.com/zen-browser/desktop/releases/download/${version}/zen.linux-specific.tar.bz2";
          sha256 = "1jh9im1zybqgi02g8azjqdviij1a5633y2byin2x2dasm7hn9lrl"; # You'll need to fill this in
        };

        nativeBuildInputs = [ pkgs.makeWrapper pkgs.autoPatchelfHook ];

        buildInputs = with pkgs; [
          gtk3
          libGL
          libdrm
          mesa
          xorg.libX11
          xorg.libXcomposite
          xorg.libXdamage
          xorg.libXext
          xorg.libXfixes
          xorg.libXrender
          xorg.libxcb
          alsa-lib
          dbus-glib
          fontconfig
          freetype
          libpulseaudio
          pango
          ffmpeg
        ];

        installPhase = ''
          mkdir -p $out/bin $out/lib/zen
          cp -r * $out/lib/zen/
          
          makeWrapper $out/lib/zen/zen $out/bin/zen \
            --set MOZ_LEGACY_PROFILES 1 \
            --set MOZ_ALLOW_DOWNGRADE 1
        '';

        meta = with pkgs.lib; {
          description = "Zen Browser";
          homepage = "https://zen-browser.app/";
          platforms = [ "x86_64-linux" ];
        };
      };
    };
}
