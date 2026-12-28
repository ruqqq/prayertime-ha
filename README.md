# PrayerTime HA Addon
Emits 'prayertime' event on prayer time and on configurable reminder offset.

Shape of payload:
```yaml
prayer_id: 1
prayer_name: Syuruk
is_reminder: false
```

## Developer
### Install
Supports `aarch64` and `amd64`. Home Assistant builds the image on the device, so nothing needs to be published.
1. Copy `config.json`, `Dockerfile`, `run.sh`, `go.mod`, `go.sum` and all `*.go` files to `/addons/prayertime-ha`
2. In Home Assistant, check for updates in the app store, then install or update PrayerTime HA

### Test build
Run `make.sh` (needs Docker).

When you change the code, bump `version` in `config.json` so Home Assistant offers the update.
