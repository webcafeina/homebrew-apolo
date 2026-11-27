# Generado por publicar.yml de webcafeina/Apolo desde empaquetado/homebrew/ (ADR 0026).
# No se edita aquí: se cambia la plantilla en Apolo.
class Apolo < Formula
  desc "Image optimizer CLI and MCP server: lighter images, just as good"
  homepage "https://apolo.webcafeina.com/"
  version "1.1.2"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Un binario por sistema, dentro de on_macos y on_linux. `brew style` lo marca (es una regla del
  # repositorio oficial, que compila desde el código), pero en un tap propio es lo normal y funciona:
  # la prueba del tap lo instala de verdad en macOS y Linux.

  on_macos do
    url "https://github.com/webcafeina/Apolo/releases/download/v1.1.2/apolo-cli-1.1.2-macos-universal.tar.gz"
    sha256 "60d0ad71e6ed9906e534e85c9812f45d3b62b39316ffcfa516967c11df6add3f"
  end

  on_linux do
    on_intel do
      url "https://github.com/webcafeina/Apolo/releases/download/v1.1.2/apolo-cli-1.1.2-linux-amd64.tar.gz"
      sha256 "e50bb4b499a8c45b404cf636a8b52b472ec8392eba2323db60e262da39d3f203"
    end
    on_arm do
      url "https://github.com/webcafeina/Apolo/releases/download/v1.1.2/apolo-cli-1.1.2-linux-arm64.tar.gz"
      sha256 "f1dfe50179a19a27169bd982d0e372717d4041e7116b92204070cbe9ae42e84a"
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
