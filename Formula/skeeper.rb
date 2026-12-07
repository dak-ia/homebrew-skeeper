class Skeeper < Formula
  desc "Minimal terminal session keeper focused on session persistence"
  homepage "https://github.com/dak-ia/skeeper"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dak-ia/skeeper/releases/download/v0.2.0/skeeper-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "f4a52c0067020cb1617158f523cd8eb40afa74cc9480fad69df308bb74316344"
    end
    on_intel do
      url "https://github.com/dak-ia/skeeper/releases/download/v0.2.0/skeeper-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "6d3b7c34afd0933c142e769e11afdeb9735fd43dd90013945b89a3cd8b63307d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dak-ia/skeeper/releases/download/v0.2.0/skeeper-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e8c658dedddea8559d1f0fa572b894d6e70686beb9c6d51b047a89f0f011511"
    end
    on_intel do
      url "https://github.com/dak-ia/skeeper/releases/download/v0.2.0/skeeper-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f49dc953c84fef98bf8ff462059157771840ac9d2026196ba3cf7969cb5d06c9"
    end
  end

  def install
    bin.install "skeeper"
    man1.install "docs/man/skeeper.1"
    bash_completion.install "docs/completions/skeeper.bash"
    zsh_completion.install "docs/completions/_skeeper"
    fish_completion.install "docs/completions/skeeper.fish"
  end

  test do
    assert_match "skeeper #{version}", shell_output("#{bin}/skeeper --version")
  end
end
