{
  fetchFromGitHub,
  ollama,
}:
let
  version = "0.40.22";
  llamaCppVersion = "b13085";
in
ollama.overrideAttrs (oldAttrs: {
  inherit version;

  src = fetchFromGitHub {
    owner = "ollama";
    repo = "ollama";
    tag = "v${version}";
    hash = "sha256-uk1kQPYOdrcMJlZAIKwBcbn8LALEKEnQIcsMtkBz3As=";
  };

  vendorHash = "sha256-uve9hwFUf+AJC05tu8R5jii6llDGyEe3ZCxnnvede78=";

  passthru = oldAttrs.passthru // {
    inherit llamaCppVersion;
    llamaCppSrc = fetchFromGitHub {
      owner = "ggml-org";
      repo = "llama.cpp";
      tag = llamaCppVersion;
      hash = "sha256-g48L4XlzRq3ONWpZj0LrO69j5eWQRiQHFCT2wgD8vTc=";
    };
  };
})
