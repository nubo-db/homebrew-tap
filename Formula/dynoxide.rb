class Dynoxide < Formula
  desc "DynamoDB emulator, verified against AWS, backed by SQLite"
  homepage "https://dynoxide.dev"
  version "1.8.1"
  license any_of: ["MIT", "Apache-2.0"]
  on_macos do
    on_arm do
      url "https://github.com/nubo-db/dynoxide/releases/download/v1.8.1/dynoxide-aarch64-apple-darwin.tar.gz"
      sha256 "118d4d11c2ecb7d0a2705daf8bdcf7aacbd80a4619b1ba8423336e88a34d2f23"
    end
    on_intel do
      url "https://github.com/nubo-db/dynoxide/releases/download/v1.8.1/dynoxide-x86_64-apple-darwin.tar.gz"
      sha256 "6af0e62a8568d07da7358ffa54cd4c25fe14eb8daf9b7eb847da869b31794421"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/nubo-db/dynoxide/releases/download/v1.8.1/dynoxide-aarch64-unknown-linux-musl.tar.gz"
      sha256 "459cfa798e907525796fd06b152bc7e55612825fdb3e9ed57a4fa73eadb521d5"
    end
    on_intel do
      url "https://github.com/nubo-db/dynoxide/releases/download/v1.8.1/dynoxide-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63b51f3cf877fd2b9d0bf2d89992f4ffb8ca12a1b855eef9a48c1e6a7967accf"
    end
  end
  def install
    bin.install "dynoxide"
  end
  test do
    assert_equal "dynoxide #{version}", shell_output("#{bin}/dynoxide --version").strip
  end
end
