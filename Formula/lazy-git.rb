class LazyGit < Formula
  include Language::Python::Virtualenv

  desc "Tiny Git prompt that lets you pick branches, commits and files"
  homepage "https://github.com/potato-yen/Lazy-Git"
  url "https://github.com/potato-yen/Lazy-Git/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "a51fb5c9b3284ed6405bfadf4d345691f535d39c4ab72acb75fa8000a071daf9"

  depends_on "python@3.15"

  resource "prompt-toolkit" do
    url "https://files.pythonhosted.org/packages/7d/ea/39b988c938f75cb75d7045b5c69f8bfed47ee2152c8837fb403de29d6fb8/prompt_toolkit-3.0.53.tar.gz"
    sha256 "9ec8a0ad96d5c56148b3f914aa79c1564c3fde5d2e6b876e7bc327e353cf8fa6"
  end

  resource "wcwidth" do
    url "https://files.pythonhosted.org/packages/26/a7/47de4acf6d05145685a9c8ac9de666af935a1cf491197e8add76d4c4f21d/wcwidth-0.9.6.tar.gz"
    sha256 "17ed780897b9dcc95eb71324425b2bc0500a6f4d4f2461db6ac4fd212daa3f3c"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    output = pipe_output(bin/"lazy-git", "help\nquit\n", 0)
    assert_match "Lazy-Git (REPL) commands", output
    assert_match "unstage", output
  end
end
