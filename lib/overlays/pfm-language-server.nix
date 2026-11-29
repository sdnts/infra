final: _prev: {
  pfm-language-server = final.stdenvNoCC.mkDerivation (finalAttrs: {
    pname = "pfm-language-server";
    version = "0.1.3";

    src = final.fetchurl {
      url = "https://registry.npmjs.org/@mdsvex/language-server/-/language-server-${finalAttrs.version}.tgz";
      hash = "sha512-eGtfi2WoCuikTpmD7546hDkCu6fW/7kbTM93jajiGj2WmpWD8kV0tt0IwbE0YICQmfEx5QDCHpZoHmE7iPdoNA==";
    };

    nativeBuildInputs = [ final.makeWrapper ];
    dontBuild = true;

    installPhase = ''
      runHook preInstall

      install -Dm644 dist/server.cjs "$out/libexec/server.cjs"
      mkdir -p "$out/bin" "$out/libexec/node_modules"
      ln -s "${final.typescript_5}/lib/node_modules/typescript" "$out/libexec/node_modules/typescript"
      makeWrapper "${final.nodejs}/bin/node" "$out/bin/pfm-language-server" \
        --add-flags "$out/libexec/server.cjs"

      runHook postInstall
    '';
  });
}
