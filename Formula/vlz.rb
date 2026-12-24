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
      url "https://github.com/verilyze/verilyze/releases/download/v0.16.0/vlz-0.16.0-macos-aarch64.tar.gz"
      sha256 "8e9891d32eb34859697d2b5517efa13e30558405339c79490652c147948a018f"
    end
    on_intel do
      odie "vlz has no Homebrew archive for Intel macOS; build from source with cargo install vlz --locked"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verilyze/verilyze/releases/download/v0.16.0/vlz-0.16.0-linux-x86_64-musl.tar.gz"
      sha256 "ebe03f4965f7a3544995d9e33c4bf79dcb05847bd8f7452e29e79ea597bca0fb"
    end
    on_arm do
      url "https://github.com/verilyze/verilyze/releases/download/v0.16.0/vlz-0.16.0-linux-aarch64-musl.tar.gz"
      sha256 "5febbe42c63792bae0104ccac69695e08510ec2812a0338476e114b06b6b10c3"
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
