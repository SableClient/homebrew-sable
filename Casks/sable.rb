cask 'sable' do
  arch arm: 'arm64', intel: 'x64'

  version '26.12.2'
  sha256 arm:   '72e788d36dd522da7cc2359828cde6fd33a3847324fd01d3c084bb8e445a48df',
         intel: '8066afa85ba29dad017537360385f91b6a5e75d7c45aa772714081b1398e1330'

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
