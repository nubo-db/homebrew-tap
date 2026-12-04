class Dynoxide < Formula
  desc "DynamoDB emulator, verified against AWS, backed by SQLite"
  homepage "https://dynoxide.dev"
  version "1.9.0"
  license any_of: ["MIT", "Apache-2.0"]
  on_macos do
    on_arm do
      url "https://github.com/nubo-db/dynoxide/releases/download/v1.9.0/dynoxide-aarch64-apple-darwin.tar.gz"
      sha256 "af44d86b732c4f37e712bb5cd5eb5d81bd1d6c1a1be6a5d6ba308b3b03551f19"
    end
    on_intel do
      url "https://github.com/nubo-db/dynoxide/releases/download/v1.9.0/dynoxide-x86_64-apple-darwin.tar.gz"
      sha256 "7914e047f31b71cc18df29712101a5f8b6d9eea2d25fa5917c0d9f987d53f0d4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/nubo-db/dynoxide/releases/download/v1.9.0/dynoxide-aarch64-unknown-linux-musl.tar.gz"
      sha256 "845276918c60f320b70649cfa440b86c23726a62a7d0ea5fe41a7d2627d25c90"
    end
    on_intel do
      url "https://github.com/nubo-db/dynoxide/releases/download/v1.9.0/dynoxide-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b9d091d4932127f4625f45be17e82eba36e6b6fe1c611626b18be736bec1a018"
    end
  end
  def install
    bin.install "dynoxide"
  end
  test do
    assert_equal "dynoxide #{version}", shell_output("#{bin}/dynoxide --version").strip
  end
end
