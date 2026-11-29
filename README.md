# Bhron Homebrew tap

Homebrew formulas and casks from [Bhron, LLC](https://bhron.org). Install anything here with
`brew install bhron-llc/tap/<name>`.

| Name | What it is |
|---|---|
| [apw](#apw) | apw with Bhron's fix so your regular browser still opens from its Dock icon. Temporary: retired once the fix ships in the official apw. |

## apw

[apw](https://github.com/bendews/apw) by Ben Dews, built from [Bhron's fork](https://github.com/Bhron-LLC/apw) with one fix: apw's hidden browser runs from its own copy of the app, so your regular browser (for example Chrome) still opens from its Dock icon while apw runs. The fix is proposed upstream in [bendews/apw#83](https://github.com/bendews/apw/pull/83); once it ships there, you can switch back to the official tap.

```bash
brew install bhron-llc/tap/apw
brew services start apw
```

Already have apw from `bendews/tap`? Switch with:

```bash
brew services stop apw
brew uninstall apw
brew untap bendews/tap
brew install bhron-llc/tap/apw
brew services start apw
```

Removing the `bendews/tap` tap matters: with both taps installed, Homebrew can't tell which `apw` you mean, and `brew services start apw` fails.

apw is licensed under GPL-3.0-or-later, and so is the fork.

Used by [Apple Passwords for Alfred](https://github.com/Bhron-LLC/alfred-apple-passwords-apw).
