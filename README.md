# Tidings

Your own news reader: it pulls the feeds you choose, groups the same story across all of them, shows how much of the
coverage comes from the left, the centre and the right, gathers the stories one side isn't covering (Blindspots), and
follows the stocks you care about. Everything stays on your computer; no account, no tracking.

Written in Rust in [suite-rs](https://github.com/Quezka/suite-rs) (`crates/tidings`); this repository holds its
packaging and releases, built from the commit in `suite-rs.ref`.

## Install

Download the `.deb` from the [latest release](https://github.com/Quezka/tidings/releases/latest):

```
sudo apt install ./quezka-tidings_*_amd64.deb
```

Then open Tidings and press **Refresh**. On the **Sources** tab, set each source's lean (Left ↔ Right) or add your own
feed; on **Markets**, follow stocks by symbol (like `AAPL` or `ENEL.MI`).

## Licence

GPL-3.0-only.
