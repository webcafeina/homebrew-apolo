# Generado por publicar.yml de webcafeina/Apolo desde empaquetado/homebrew/ (ADR 0026).
# No se edita aquí: se cambia la plantilla en Apolo.
class Apolo < Formula
  desc "Image optimizer CLI and MCP server: lighter images, just as good"
  homepage "https://apolo.webcafeina.com/"
  version "1.1.5"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Un binario por sistema, dentro de on_macos y on_linux. `brew style` lo marca (es una regla del
  # repositorio oficial, que compila desde el código), pero en un tap propio es lo normal y funciona:
  # la prueba del tap lo instala de verdad en macOS y Linux.

  on_macos do
    url "https://github.com/webcafeina/Apolo/releases/download/v1.1.5/apolo-cli-1.1.5-macos-universal.tar.gz"
    sha256 "7341f2df5ac6b2f03a566d456fc8a41c008a609af9edf92b2e34bbd61695e285"
  end

  on_linux do
    on_intel do
      url "https://github.com/webcafeina/Apolo/releases/download/v1.1.5/apolo-cli-1.1.5-linux-amd64.tar.gz"
      sha256 "3e241c7ac7603db1088b530d66cb02d072e15a53d19d8cc86645a16ba9ef6642"
    end
    on_arm do
      url "https://github.com/webcafeina/Apolo/releases/download/v1.1.5/apolo-cli-1.1.5-linux-arm64.tar.gz"
      sha256 "cc118acacf72dd0df9a5f6450b9ecad97bcf6b9a086fcbf08c8a0fe645e15d97"
    end
  end

  def install
    bin.install "apolo", "apolo-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/apolo --version")
    assert_match version.to_s, shell_output("#{bin}/apolo-mcp --version 2>&1")
  end
end
