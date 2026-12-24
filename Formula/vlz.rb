# SPDX-FileCopyrightText: 2026 Travis Post <post.travis@gmail.com>
#
# SPDX-License-Identifier: GPL-3.0-or-later

class Vlz < Formula
  desc "Fast, modular Software Composition Analysis tool"
  homepage "https://github.com/verilyze/verilyze"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/verilyze/verilyze/releases/download/v0.17.0/vlz-0.17.0-macos-aarch64.tar.gz"
      sha256 "fdc8fefb1d9cfe6b32be1dbfe212e5e94e372e78b21a8a232cf0e2458a2467c9"
    end
    on_intel do
      odie "vlz has no Homebrew archive for Intel macOS; build from source with cargo install vlz --locked"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verilyze/verilyze/releases/download/v0.17.0/vlz-0.17.0-linux-x86_64-musl.tar.gz"
      sha256 "1ccd1e554fb433f012e2b71489f2debf9ffa10bfe3f7722fffa047eaa44d456d"
    end
    on_arm do
      url "https://github.com/verilyze/verilyze/releases/download/v0.17.0/vlz-0.17.0-linux-aarch64-musl.tar.gz"
      sha256 "75f07721f7c75af27dc1c3e827a181e312d5ad279883bf66cd8a92c6df36f9bf"
    end
  end

  def install
    bin.install "bin/vlz"
    man1.install "share/man/man1/vlz.1"
    man5.install "share/man/man5/verilyze.conf.5"
    bash_completion.install "share/bash-completion/completions/vlz" => "vlz"
    zsh_completion.install "share/zsh/site-functions/_vlz"
    fish_completion.install "share/fish/vendor_completions.d/vlz.fish"
    doc.install "LICENSE", "THIRD-PARTY-LICENSES"
    pkgshare.install "share/doc/verilyze/verilyze.conf.example"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vlz --version")
  end
end
