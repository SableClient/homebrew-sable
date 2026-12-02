cask 'sable' do
  arch arm: 'arm64', intel: 'x64'

  version '26.12.1'
  sha256 arm:   'e8b8150489ec43c4d9c2b94fa01ca83dcea5b43ddb4fb377500a5b1fc43f38b1',
         intel: 'f0ad8ce68ca367a60720fba402e213357acce1a8eca1a2df8457da8eb2c4ceda'

  url "https://git.sable.moe/SableClient/sable-next/releases/download/v#{version}/sable-#{version}-#{arch}.dmg"
  name 'Sable'
  desc 'Client for the Matrix chat network'
  homepage 'https://sable.moe/'

  livecheck do
    url 'https://git.sable.moe/SableClient/sable-next/releases'
    regex(%r{/releases/tag/v?(\d+(?:\.\d+)+)}i)
  end

  auto_updates true
  depends_on :macos

  app 'Sable.app'

  uninstall quit: 'moe.sable.client'

  zap trash: [
    '~/Library/Application Support/moe.sable.client',
    '~/Library/Application Support/moe.sable.client.electron',
    '~/Library/Caches/moe.sable.client',
    '~/Library/HTTPStorages/moe.sable.client',
    '~/Library/Preferences/moe.sable.client.plist',
    '~/Library/Saved Application State/moe.sable.client.savedState',
    '~/Library/WebKit/moe.sable.client'
  ]
end
