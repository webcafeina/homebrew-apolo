# Generado por publicar.yml de webcafeina/Apolo desde empaquetado/homebrew/ (ADR 0026).
# No se edita aquí: se cambia la plantilla en Apolo.
class Apolo < Formula
  desc "Image optimizer CLI and MCP server: lighter images, just as good"
  homepage "https://apolo.webcafeina.com/"
  version "1.1.0"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Un binario por sistema, dentro de on_macos y on_linux. `brew style` lo marca (es una regla del
  # repositorio oficial, que compila desde el código), pero en un tap propio es lo normal y funciona:
  # la prueba del tap lo instala de verdad en macOS y Linux.

  on_macos do
    url "https://github.com/webcafeina/Apolo/releases/download/v1.1.0/apolo-cli-1.1.0-macos-universal.tar.gz"
    sha256 "c2ab522f4ae4f4c7bd4b574d83fc183e3c08e1450a2b616db059ec5ad8d2126b"
  end

  on_linux do
    on_intel do
      url "https://github.com/webcafeina/Apolo/releases/download/v1.1.0/apolo-cli-1.1.0-linux-amd64.tar.gz"
      sha256 "891b172c2f64c07f422009098b1d1891cd6b1e267db2c108a9972b629cec84c3"
    end
    on_arm do
      url "https://github.com/webcafeina/Apolo/releases/download/v1.1.0/apolo-cli-1.1.0-linux-arm64.tar.gz"
      sha256 "6b7671da37eaecd87449c6bdedc211710612d22d40e033b48882ecf23a7d0b5a"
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
