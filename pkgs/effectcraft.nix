{
  lib,
  rustPlatform,
  fetchFromGitHub,
  stdenv,
  pkg-config,
  alsa-lib,
  wayland,
  makeWrapper,
  libxkbcommon,
  vulkan-loader,
  libglvnd,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "effectcraft";
  version = "0.27.0";

  src = fetchFromGitHub {
    owner = "storytold";
    repo = "effectcraft";
    tag = "v${finalAttrs.version}";
    hash = "sha256-Yo+cOzur0Oj3c4HR2Q0/AeRUqLTNGw5dDLSietAk0EY=";
  };

  cargoLock = {
    lockFile = finalAttrs.src + "/Cargo.lock";
    outputHashes = {
      "cpal-0.18.2" = "sha256-6wR9g/9c1Va9O4nbfGrouAGIxTox9Jgy9pfCdWiJCUw=";
      "craft-aaf-0.1.0" = "sha256-MS0VYRVQr6z9aalILixw3PB8VkQDTGRMWNosC5W3UNE=";
      "craft-ai-agents-0.1.0" = "sha256-d/tJzTJVVDsVtBvpILMF3+eEDGTt9BEp71b2bB8cn7Q=";
      "ecolor-0.37.0" = "sha256-y3k1iY3lNWhnTwvw5uj19VlbIPrah6KV5rqjDcIdMuM=";
      "filmcraft-bitstream-0.21.1" = "sha256-YpRyqRmxntXrKKI4WMwmdtLGJl/QWL/rdCVLENoc3FI=";
      "winit-0.30.13" = "sha256-pFyvXTo39vKL6uA5MDnfqq50QzGSycoU5hv3jmmjXh8=";
    };
  };

  cargoBuildFlags = [ "-p" "effectcraft" "-p" "effectcraft-cli" ];

  doCheck = false;

  nativeBuildInputs = lib.optionals stdenv.isLinux [ pkg-config makeWrapper ];
  buildInputs = lib.optionals stdenv.isLinux [
    alsa-lib
    wayland
    libxkbcommon
  ];

  postInstall = lib.optionalString stdenv.isLinux ''
    for bin in effectcraft effectcraft-cli; do
      wrapProgram $out/bin/$bin --prefix LD_LIBRARY_PATH : ${
        lib.makeLibraryPath [
          alsa-lib
          wayland
          libxkbcommon
          vulkan-loader
          libglvnd
        ]
      } --set __EGL_VENDOR_LIBRARY_DIRS /run/opengl-driver/share/glvnd/egl_vendor.d
    done

    install -Dm644 packaging/linux/ai.storyteller.effectcraft.desktop \
      $out/share/applications/ai.storyteller.effectcraft.desktop

    for size in 16x16 24x24 32x32 48x48 64x64 128x128 256x256 512x512; do
      install -Dm644 assets/app-icon/hicolor/$size/apps/ai.storyteller.effectcraft.png \
        $out/share/icons/hicolor/$size/apps/ai.storyteller.effectcraft.png
    done
  '';

  meta = with lib; {
    description = "Motion graphics and visual effects; an open-source reimplementation of Adobe After Effects";
    homepage = "https://github.com/storytold/effectcraft";
    license = with licenses; [ mit asl20 ];
    mainProgram = "effectcraft";
    platforms = platforms.linux ++ platforms.darwin;
  };
})
