class CodebuddyCode < Formula
  desc "AI-powered coding assistant for terminal, IDE, and GitHub"
  homepage "https://cnb.cool/codebuddy/codebuddy-code"
  license "MIT"
  version "2.189.0"

  base_url = "https://acc-1258344699.cos.ap-guangzhou.myqcloud.com/@tencent-ai/codebuddy-code/releases/download/#{version}"

  if OS.mac?
    if Hardware::CPU.arm?
      url "#{base_url}/codebuddy-code_Darwin_arm64.tar.gz"
      sha256 "5fc502cd40331843f45a6e9d9bf2b45b8e80eb9442a10fda19e306473887f3a5"
    else
      url "#{base_url}/codebuddy-code_Darwin_x86_64.tar.gz"
      sha256 "5621318246521433cbe897f71a9f02f0385841348f30b18c4a6dc60b95ed29e5"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      if File.exist?("/lib/libc.musl-aarch64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        url "#{base_url}/codebuddy-code_Linux_arm64_musl.tar.gz"
        sha256 "30fc68ecc3ebd407e2001914137d76fadccbbc546ed3fa65ca84d37b59417d83"
      else
        url "#{base_url}/codebuddy-code_Linux_arm64.tar.gz"
        sha256 "40aa782c1c35a4bf45c8bee8c7e271ca422760b7c1fc742f3557644dc0f180f7"
      end
    else
      if File.exist?("/lib/libc.musl-x86_64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        url "#{base_url}/codebuddy-code_Linux_x86_64_musl.tar.gz"
        sha256 "c0fe543a82a22bc912e68033fef396f3ae87e857386e05d3d0f5baa3c1d45b0b"
      else
        url "#{base_url}/codebuddy-code_Linux_x86_64.tar.gz"
        sha256 "a967b31a36dd511e52d2fefb6e2cbddc20b5c81c295a3f83699cf6077f21571c"
      end
    end
  end

  def install
    bin.install "codebuddy"
    bin.install_symlink "codebuddy" => "cbc"
    # The sandbox feature requires the bundled vendor directory (sandbox-cli,
    # sandbox-center, Runtime Kit shim, genie-trash) to be installed next to
    # the binary, i.e. at <prefix>/bin/vendor/<...>.
    (bin/"vendor").install Dir["vendor/*"]
  end

  test do
    assert_predicate bin/"codebuddy", :exist?
    assert_predicate bin/"codebuddy", :executable?
    assert_predicate bin/"cbc", :exist?
    output = shell_output("#{bin}/codebuddy --version")
    assert_match version.to_s, output
  end
end
