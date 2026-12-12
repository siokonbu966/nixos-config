{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  fontconfig,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "ink";
  version = "0.16.0";

  src = fetchFromGitHub {
    owner = "borghei";
    repo = "ink";
    rev = "v${finalAttrs.version}";
    hash = "sha256-9L9MHXJK8aXytX+oew1IVSiiPkqjMPCVawSt0etMKyo=";
  };

  cargoLock = {
    lockFile = finalAttrs.src + "/Cargo.lock";
  };

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ fontconfig ];

  meta = with lib; {
    description = "A terminal markdown reader that actually looks good";
    homepage = "https://github.com/borghei/ink";
    license = licenses.unfreeRedistributable;
    mainProgram = "ink";
    platforms = platforms.linux ++ platforms.darwin;
  };
})
