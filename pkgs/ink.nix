{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  fontconfig,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "ink";
  version = "0.17.2";

  src = fetchFromGitHub {
    owner = "borghei";
    repo = "ink";
    rev = "v${finalAttrs.version}";
    hash = "sha256-A0rdz/YLFhvKul+L6Gc52gKqUrknl+R4ld4ekAA4pw8=";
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
