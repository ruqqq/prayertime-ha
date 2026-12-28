# PrayerTime HA Addon
Emits 'prayertime' event on prayer time and on configurable reminder offset.

Shape of payload:
```yaml
prayer_id: 1
prayer_name: Syuruk
is_reminder: false
```

## Install
Add `https://github.com/ruqqq/homeassistant-repository` as a repository in the Home Assistant app store, then install PrayerTime HA. Supports `aarch64` and `amd64`.

## Developer
### Test build
Run `make.sh` (needs Docker).

### Release
1. Bump `version` in `config.json` and push to `master`. GitHub Actions publishes `ghcr.io/ruqqq/prayertime-ha`.
2. Once the workflow passes, copy `config.json` to `prayertime-ha/` in [homeassistant-repository](https://github.com/ruqqq/homeassistant-repository) and push.
