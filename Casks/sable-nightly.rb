cask 'sable-nightly' do
  arch arm: 'arm64'

  version '26.12.6-nightly.31.2153.gec6c1c'
  sha256 arm:   '8570d661744d9b5d669e4eee0340161a74d17d320650c1434d3fa415ab24d15b'

  url "https://git.sable.moe/SableClient/sable-next/releases/download/nightly-#{version}/sable-#{version}-#{arch}.dmg"
  name 'Sable Nightly'
  desc 'Client for the Matrix chat network'
  homepage 'https://sable.moe/'

  livecheck do
    url 'https://git.sable.moe/SableClient/sable-next/releases/download/nightly/nightly-mac.yml'
    strategy :electron_builder
  end

  auto_updates true
  depends_on :macos

  app 'Sable Nightly.app'

  uninstall quit: 'moe.sable.next.electron'

  zap trash: [
    '~/Library/Application Support/moe.sable.next.nightly',
    '~/Library/Application Support/moe.sable.next.nightly-account-*',
    '~/Library/Application Support/moe.sable.next.nightly.electron',
    '~/Library/Caches/moe.sable.next.electron',
    '~/Library/Caches/moe.sable.next.electron.ShipIt',
    '~/Library/HTTPStorages/moe.sable.next.electron',
    '~/Library/Preferences/moe.sable.next.electron.plist',
    '~/Library/Saved Application State/moe.sable.next.electron.savedState'
  ]
end
