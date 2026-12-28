# Development

One MV3 codebase in `extension/` for both browsers; `Safari/` is the host app Safari needs.

## Why autofill fails on the site

The card form is a GWT app in a cross-origin iframe (`https://spos.gib.gov.tr/Spos/OdemeSunucusu`).

- The CVV is created as `type="password"` and the card number (`autocomplete="off"`) becomes one on every blur. Browsers remember that a field was ever a password field, so changing the type afterwards is not enough: both then offer passwords.
- The other fields have no `autocomplete` label.
- The site formats the number and looks up the card only on `keyup`, comparing with the value it saw on `keydown`.

## How it is fixed

- `password.js` runs in the page (`world: MAIN`, before the site's scripts) and turns every attempt to set `type="password"` into a masked text field (`content.css`).
- `content.js` adds the `autocomplete` labels and the missing `keyup`.

Fields are found by id (`FIELDS` in `content.js`), so check those first if the site changes. The foreign card tab uses `tdvdforeignkart*` ids and isn't labelled.

## Building

- Chrome: load `extension/` unpacked.
- Userscript: `scripts/userscript.sh` writes `build/GIBKart.user.js` from the same files. It runs at `document-start` in the page (`@grant none`, `@sandbox raw`, `@inject-into page`); in an isolated world `password.js` would patch the wrong prototypes and do nothing.
- Safari: run `xcodegen`, then build and run the GIBKart scheme in Xcode.
- Test: open `test/form.html`; it mimics the site's handlers and lists PASS/FAIL. Real autofill has to be tried on the site.
- Icons: `scripts/icons.sh` renders `scripts/icon.svg`.

## Releasing

1. Set `version` in `extension/manifest.json` and commit.
2. `scripts/release.sh` builds both zips and the userscript into `build/release` and notarizes the Safari app (`NOTARY_PROFILE` is the notarytool keychain profile).
3. Publish them as a GitHub release. Installed userscripts update from `releases/latest/download/GIBKart.user.js`. The file names must stay the same: the README links to `releases/latest/download/…`.
