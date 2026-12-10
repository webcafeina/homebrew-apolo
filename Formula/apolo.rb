# Generado por publicar.yml de webcafeina/Apolo desde empaquetado/homebrew/ (ADR 0026).
# No se edita aquí: se cambia la plantilla en Apolo.
class Apolo < Formula
  desc "Image optimizer CLI and MCP server: lighter images, just as good"
  homepage "https://apolo.webcafeina.com/"
  version "1.1.4"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Un binario por sistema, dentro de on_macos y on_linux. `brew style` lo marca (es una regla del
  # repositorio oficial, que compila desde el código), pero en un tap propio es lo normal y funciona:
  # la prueba del tap lo instala de verdad en macOS y Linux.

  on_macos do
    url "https://github.com/webcafeina/Apolo/releases/download/v1.1.4/apolo-cli-1.1.4-macos-universal.tar.gz"
    sha256 "55b608c34f28e61025cf53ee94566c7482cd8f7198cdbb24851e8d98bd650a3c"
  end

  on_linux do
    on_intel do
      url "https://github.com/webcafeina/Apolo/releases/download/v1.1.4/apolo-cli-1.1.4-linux-amd64.tar.gz"
      sha256 "ca094d6fbaf48f7903ab2d949a048bf8c9853ecdae861bd1eba233be7b30b732"
    end
    on_arm do
      url "https://github.com/webcafeina/Apolo/releases/download/v1.1.4/apolo-cli-1.1.4-linux-arm64.tar.gz"
      sha256 "51ca0230b0a98498b0b272f69ae9cd6be05a4114f02a0df86aa8f87c47b306e9"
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
