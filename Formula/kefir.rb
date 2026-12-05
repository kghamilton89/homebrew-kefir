class Kefir < Formula
  include Language::Python::Virtualenv

  desc "Manage split routing across existing VPN connections"
  homepage "https://github.com/kghamilton89/kefir"
  url "https://github.com/kghamilton89/kefir/archive/56d33f29b72f6708a47b9c7ab7b2298ac95c4c52.tar.gz"
  version "0.1.0rc1"
  sha256 "5249686421b4e056dc6d0d66fdbacef10317040edd17b23503eeb0789db0c386"
  license "MIT"

  depends_on :macos
  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources(system_site_packages: false)
  end

  def caveats
    <<~EOS
      Run `kefir setup` as your normal user to choose your VPN and routing mode.
      Installation does not change routes or start background services.
      Device setup requests administrator authentication for its protected helper.
      After a package upgrade, run `kefir upgrade` to update that helper.
      This is a release candidate; see the README for supported platforms and scope.
    EOS
  end

  test do
    assert_match "0.1.0rc1", shell_output("#{bin}/kefir --version")
    policy = testpath/"policy.json"
    policy.write <<~JSON
      {"schema":1,"mode":"device","routing":"listed-vpn","on_disconnect":"block",
       "subdomains":true,"autostart":false,"interface":"","sites":[]}
    JSON
    system bin/"kefir", "--config", policy, "add", "example.com"
    assert_equal ["example.com"], JSON.parse(shell_output("#{bin}/kefir --config #{policy} list --json"))["sites"]
    system bin/"kefir", "--config", policy, "remove", "example.com"
    assert_empty JSON.parse(shell_output("#{bin}/kefir --config #{policy} list --json"))["sites"]
    system libexec/"bin/python", "-I", "-c", "import kefir.device_service, kefir.macho"
  end
end
