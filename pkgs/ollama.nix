{
  fetchFromGitHub,
  ollama,
}:
let
  version = "0.40.24";
  llamaCppVersion = "b13448";
in
ollama.overrideAttrs (oldAttrs: {
  inherit version;

  src = fetchFromGitHub {
    owner = "ollama";
    repo = "ollama";
    tag = "v${version}";
    hash = "sha256-xJpVaNfFtTK8UbgvlQ3yYGypUS00rszfQvH7jwy8KwE=";
  };

  vendorHash = "sha256-UHzfIaiEKZJ2woVBxlrk6fr9jtYO5oziC3ZObU2k1aQ=";

  passthru = oldAttrs.passthru // {
    inherit llamaCppVersion;
    llamaCppSrc = fetchFromGitHub {
      owner = "ggml-org";
      repo = "llama.cpp";
      tag = llamaCppVersion;
      hash = "sha256-j1GNe1kjM017pT7PxVFKNZQTTnIZCAkrl78n6GM7IC8=";
    };
  };
})
