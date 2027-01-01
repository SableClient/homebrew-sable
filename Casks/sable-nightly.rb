cask 'sable-nightly' do
  arch arm: 'arm64'

  version '27.1.0-nightly.1.1157.g1de769'
  sha256 arm:   '6dcf1302cfa8c347db2ae63f4e0b23f25210b8ef2597e76190805a2df6ff62b2'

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
