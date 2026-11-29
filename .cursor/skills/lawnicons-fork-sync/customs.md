# Fork custom icons

Preserve these drawables/links unless the user chooses upstream.

## Custom SVGs (fork-owned)

| drawable | Typical name |
|----------|----------------|
| `cdek` | СДЭК / CDEK |
| `incy` | INCY |
| `memdm` | Self Service |
| `meshcore` | MeshCore |
| `omnissa_hub` | Hub |
| `omnissa_tunnel` | Tunnel |
| `omnissa_web` | Web |
| `owenclave` | Owenclave |
| `pebble` | Pebble |
| `podorozhnik` | Подорожник / Podorozhnik |
| `pv4f` | PV4F |
| `sutochno` | Суточно.ру / Sutochno |
| `t_investing` | Т-Инвестиции / T-Investments |
| `t_mob` | Т-Мобайл / T-Mobile |
| `trueconf` | Труконф / TrueConf |
| `tuvio` | Tuvio |

## Known upstream collisions

| Fork | Upstream tendency | Status |
|------|-------------------|--------|
| `t_investing` | often `t_bank` | Ask user |
| `t_mob` | often `t_bank` | Ask user |
| Boxer (`omnissa_boxer`) | `boxer` | Prefer upstream `boxer`; no custom SVG |
| Yandex IoT `IotLauncherActivity` name | «Дом с Алисой» | Prefer upstream naming |

## Extra links to keep in mind

- Pocket Casts `MainActivityDefault` link (if present in appfilter)
- Omnissa Hub/Tunnel/Web component lines above

When auditing after merge: for each custom drawable, check whether upstream introduced the same `component=` with a different `drawable=` or `name=`.
