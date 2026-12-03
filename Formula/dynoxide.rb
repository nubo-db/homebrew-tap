class Dynoxide < Formula
  desc "DynamoDB emulator, verified against AWS, backed by SQLite"
  homepage "https://dynoxide.dev"
  version "1.8.2"
  license any_of: ["MIT", "Apache-2.0"]
  on_macos do
    on_arm do
      url "https://github.com/nubo-db/dynoxide/releases/download/v1.8.2/dynoxide-aarch64-apple-darwin.tar.gz"
      sha256 "0a6dbe05f7eca0bcfa9b628f7e1b53884151c598205fc9418d028bf4d45d2285"
    end
    on_intel do
      url "https://github.com/nubo-db/dynoxide/releases/download/v1.8.2/dynoxide-x86_64-apple-darwin.tar.gz"
      sha256 "d6bceeeabd041fb9de1e27d3397773614d94cd2aa5e1f5ae0b66e06dfa5dd622"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/nubo-db/dynoxide/releases/download/v1.8.2/dynoxide-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5fe2d6882993b709736c58d5c5519437aee29f1bf9a1317dcf8d6a1b929c0b07"
    end
    on_intel do
      url "https://github.com/nubo-db/dynoxide/releases/download/v1.8.2/dynoxide-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f3f37fc873ad65892c469930b118685e953eecc4b27dabbe35b220c6a53e2085"
    end
  end
  def install
    bin.install "dynoxide"
  end
  test do
    assert_equal "dynoxide #{version}", shell_output("#{bin}/dynoxide --version").strip
  end
end
