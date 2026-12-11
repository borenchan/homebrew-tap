class Sdkm < Formula
  desc "Cross-platform SDK version manager (Java, Node.js, Python, Maven, Go...)"
  homepage "https://github.com/borenchan/sdkmate"
  version "0.6.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/borenchan/sdkmate/releases/download/v0.6.6/sdkm-macos-aarch64.tar.gz"
      sha256 "251b73be99e81835f340a9636a247c134af22cc099c8648d987c3e2037ff9bcd"
    else
      url "https://github.com/borenchan/sdkmate/releases/download/v0.6.6/sdkm-macos-x86_64.tar.gz"
      sha256 "1f918f40c13f86f72bb1a533206dae0c461bfade36a7988b13b2e95291c7dc55"
    end
  end

  on_linux do
    # musl 全静态产物：不依赖宿主 glibc 版本
    if Hardware::CPU.arm?
      url "https://github.com/borenchan/sdkmate/releases/download/v0.6.6/sdkm-linux-aarch64-musl.tar.gz"
      sha256 "9b04aebda08d8c95fb452e0ffb2ccc9f026cad3745a4212576cbac1a8de79d65"
    else
      url "https://github.com/borenchan/sdkmate/releases/download/v0.6.6/sdkm-linux-x86_64-musl.tar.gz"
      sha256 "718ae86b9b0379030b0769b3ac9e9829e367a5b9ef51fb5528b4215eed77100e"
    end
  end

  # 压缩包只含隐藏目录 .sdkm/，brew 默认 stage 用 Dir["*"] 判空 archive
  # 匹配不到点前缀目录会误报 "Empty archive"；这里手动解包跳过该检查
  def stage(*_args, **_opts, &_block)
    self.buildpath = Pathname.pwd
    system "tar", "xzf", active_spec.downloader.cached_location.to_s
    _block.call
  ensure
    self.buildpath = nil
  end

  def install
    # 压缩包内 .sdkm/ 目录包裹二进制；真身放 libexec，bin 暴露 wrapper
    libexec.install ".sdkm/sdkm"

    # home 默认指向 brew 持久目录（brew upgrade 不丢已装 SDK）；用户自设 SDKM_HOME 优先
    (bin/"sdkm").write <<~SH
      #!/bin/bash
      export SDKM_HOME="${SDKM_HOME:-#{var}/sdkm}"
      exec "#{libexec}/sdkm" "$@"
    SH
    chmod 0755, bin/"sdkm"
  end

  post_install_steps do
    mkdir_p "sdkm", base: :var
  end

  def caveats
    <<~EOS
      Run `sdkm init` to set up PATH and shell integration.
      SDK data lives in #{var}/sdkm (override with SDKM_HOME).
      Use `brew upgrade sdkm` instead of `sdkm self update`.
    EOS
  end

  test do
    system bin/"sdkm", "--version"
  end
end