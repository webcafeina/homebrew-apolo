# Generado por publicar.yml de webcafeina/Apolo desde empaquetado/homebrew/ (ADR 0026).
# No se edita aquí: se cambia la plantilla en Apolo.
class Apolo < Formula
  desc "Image optimizer CLI and MCP server: lighter images, just as good"
  homepage "https://apolo.webcafeina.com/"
  version "1.1.3"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Un binario por sistema, dentro de on_macos y on_linux. `brew style` lo marca (es una regla del
  # repositorio oficial, que compila desde el código), pero en un tap propio es lo normal y funciona:
  # la prueba del tap lo instala de verdad en macOS y Linux.

  on_macos do
    url "https://github.com/webcafeina/Apolo/releases/download/v1.1.3/apolo-cli-1.1.3-macos-universal.tar.gz"
    sha256 "c6820826e1f6fb6114012aa1966c89ed81653e6b98f7418ac579aacedfad5715"
  end

  on_linux do
    on_intel do
      url "https://github.com/webcafeina/Apolo/releases/download/v1.1.3/apolo-cli-1.1.3-linux-amd64.tar.gz"
      sha256 "f263f3e55269ac746a7286ac816afa3c43bd77a2461e0c89a9b735e1b97a2ea1"
    end
    on_arm do
      url "https://github.com/webcafeina/Apolo/releases/download/v1.1.3/apolo-cli-1.1.3-linux-arm64.tar.gz"
      sha256 "3028bc8313ef1a601fdd3ce2aab37849a3135531b4985c30e84f0fe57ab3fdd7"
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
