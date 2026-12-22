class CommandFinder < Formula
  desc "Zsh fzf picker for your own aliases, functions and documented commands"
  homepage "https://github.com/iskerwin/zsh-launcher"
  url "https://github.com/iskerwin/zsh-launcher/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "25a75b0fc371be8fda2812e7ac9666c4dcfb26abc5ccb5eb3198879a7e5c0c1f"
  license "MIT"

  depends_on "fzf"
  uses_from_macos "zsh"

  def install
    pkgshare.install "command-finder.plugin.zsh", "core.zsh", "lib", "sources", "ui"
  end

  def caveats
    <<~EOS
      To activate zsh-launcher, add to your ~/.zshrc:
        CF_BINDKEY='^]'
        source #{opt_pkgshare}/command-finder.plugin.zsh
        alias zl=command_finder
      For the full look shared with other tools, also install iskerwin/tap/zsh-ui.
      Entries from other programs (CF_SOURCES, JSON Lines) need jq.
      Run cf-doctor to check the setup.
    EOS
  end

  test do
    assert_equal "command_finder: function\ncf-doctor: function\ncf::context: function",
      shell_output("zsh -f -c 'source #{pkgshare}/command-finder.plugin.zsh && whence -w command_finder cf-doctor cf::context'").chomp
  end
end
