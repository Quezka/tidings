# tidings

## what
own ground-news-like reader (user ask 2026-11-16, name "Tidings"): stories grouped across sources, coverage bar L/C/R, blindspots, markets watchlist, source leans
src = `../suite-rs/crates/tidings` (rust, kit ui); this repo = packaging + releases, built @ `suite-rs.ref`
desktop only for now; phone (kotlin) = later
## build
`cargo test -p tidings` @ suite-rs; `./tidings --demo [--screenshot x.png --tab stories|blindspots|markets|sources --width W]`
feeds = `curl` (no tls stack); rss + atom (`roxmltree`); store = `~/.local/share/tidings/*.json`
## release
bump `crates/tidings/Cargo.toml` @ suite-rs + push -> update `suite-rs.ref` here + CHANGELOG + metainfo -> tag `vX.Y.Z`
## todo
phone app (kotlin); more default sources; per-ticker price (no key finance feed); sync later
