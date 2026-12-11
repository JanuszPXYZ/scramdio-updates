# Scramdio updates

Update feed for Scramdio, a macOS menu bar app that disguises your voice in real time.

This repository is served with GitHub Pages. It's Scramdio's website and its update feed, generated
from the (private) app repository by `scripts/publish-website.sh` and `scripts/release.sh`:

- `index.html`, `privacy.html`, `img/`: the website
- `Scramdio.dmg` / `Scramdio-<version>.dmg`: the notarized download (latest version only)
- `uninstall.sh`: removes Scramdio if the app has already been deleted
- `appcast.xml`: the [Sparkle](https://sparkle-project.org) update feed that Scramdio checks
- `Scramdio-<version>.zip`, `*.delta`: notarized, EdDSA-signed update archives

Please don't rename or delete this repository: every installed copy of Scramdio checks
`https://januszpxyz.github.io/scramdio-updates/appcast.xml`.
