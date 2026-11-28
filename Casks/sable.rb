cask 'sable' do
  arch arm: 'arm64', intel: 'x64'

  version '26.11.5'
  sha256 arm:   '39d977827b50c624bbbeac84655c8245afdfa17925fd6ec4749f4b4cf165c9a5',
         intel: 'd658640fd038e7e22e1c6dca3ce4b12363f68d85ed00583d6e682422eb228d0f'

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
