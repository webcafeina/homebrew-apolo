# Generado por publicar.yml de webcafeina/Apolo desde empaquetado/homebrew/ (ADR 0026).
# No se edita aquí: se cambia la plantilla en Apolo.
class Apolo < Formula
  desc "Image optimizer CLI and MCP server: lighter images, just as good"
  homepage "https://apolo.webcafeina.com/"
  version "1.1.1"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Un binario por sistema, dentro de on_macos y on_linux. `brew style` lo marca (es una regla del
  # repositorio oficial, que compila desde el código), pero en un tap propio es lo normal y funciona:
  # la prueba del tap lo instala de verdad en macOS y Linux.

  on_macos do
    url "https://github.com/webcafeina/Apolo/releases/download/v1.1.1/apolo-cli-1.1.1-macos-universal.tar.gz"
    sha256 "c48cd7507b859e3edc308c7c870aae53c63a157f42a0f609b0977f8919b05cf2"
  end

  on_linux do
    on_intel do
      url "https://github.com/webcafeina/Apolo/releases/download/v1.1.1/apolo-cli-1.1.1-linux-amd64.tar.gz"
      sha256 "0e059286386fd4fbce4104c3e79326919696ae79504d6de5b6be725d881420d0"
    end
    on_arm do
      url "https://github.com/webcafeina/Apolo/releases/download/v1.1.1/apolo-cli-1.1.1-linux-arm64.tar.gz"
      sha256 "e4d18a4d7749d633b373e7e863a78b484cf1a41c2126c183c673ced7f1930253"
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
