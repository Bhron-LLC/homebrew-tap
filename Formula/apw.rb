class Apw < Formula
  desc "CLI for Apple Passwords (iCloud Keychain), with Bhron's browser fix"
  homepage "https://github.com/Bhron-LLC/apw"
  url "https://github.com/Bhron-LLC/apw.git",
      tag:      "v1.1.1-bhron.3",
      revision: "6b1e60a39a575d143e3195f39b17aae75e958ac1"
  version "1.1.1-bhron.3"
  license "GPL-3.0-or-later"
  head "https://github.com/Bhron-LLC/apw.git", branch: "bhron"

  depends_on "deno" => :build
  depends_on :macos

  def install
    system "deno", "compile", "--allow-all", "-o", "apw", "src/cli.ts"
    bin.install "apw"
  end

  service do
    run [opt_bin/"apw", "start"]
    keep_alive true
    log_path var/"log/apw.log"
    error_log_path var/"log/apw.log"
  end

  test do
    assert_match "a CLI for Apple Passwords", shell_output("#{bin}/apw --help")
  end
end
