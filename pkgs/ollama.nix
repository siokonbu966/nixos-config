{
  fetchFromGitHub,
  ollama,
}:
let
  version = "0.40.26";
  llamaCppVersion = "b13665";
in
ollama.overrideAttrs (oldAttrs: {
  inherit version;

  src = fetchFromGitHub {
    owner = "ollama";
    repo = "ollama";
    tag = "v${version}";
    hash = "sha256-U00MvCO7sHbWi5V2oaHwRmPgMTBoW35XYhaLeMNduog=";
  };

  vendorHash = "sha256-Le4a+EH3Uf7eUMUeeogfnrx/QxBFbMNTmVb7wcY0xWQ=";

  passthru = oldAttrs.passthru // {
    inherit llamaCppVersion;
    llamaCppSrc = fetchFromGitHub {
      owner = "ggml-org";
      repo = "llama.cpp";
      tag = llamaCppVersion;
      hash = "sha256-Sk2P6lTXqy+fKyFFCrHHA1FAWRqqLQ6npXsgsohopm4=";
    };
  };
})
