class MailsendGo < Formula
  desc "A CLI tool to send mail via SMTP protocol"
  homepage "https://github.com/muquit/mailsend-go"
  version "1.0.15"
  
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/muquit/mailsend-go/releases/download/v1.0.15/mailsend-go-v1.0.15-darwin-arm64.d.tar.gz"
    sha256 "eafadf08ed7d78af689dce32d97dedf5aebd776e252d44a0a33e36c288a1d9a4"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/muquit/mailsend-go/releases/download/v1.0.15/mailsend-go-v1.0.15-darwin-amd64.d.tar.gz"
    sha256 "fb9392725d160406c2f5181d63854d2c197cc9c4730c66fe2d9418f6b768eaf1"
  end
  
  def install
    if Hardware::CPU.arm?
      bin.install "mailsend-go-v#{version}-darwin-arm64" => "mailsend-go"
    else
      bin.install "mailsend-go-v#{version}-darwin-amd64" => "mailsend-go"
    end
  end
end
