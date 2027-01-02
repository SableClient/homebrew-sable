cask 'sable-nightly' do
  arch arm: 'arm64'

  version '27.1.0-nightly.2.1048.gd890ac'
  sha256 arm:   '500f081b23a35be10184aad7550716ed5cf9f5bfcdfac49ade4140a68693de56'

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
