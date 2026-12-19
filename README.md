# Bhron Homebrew tap

Homebrew formulas and casks from [Bhron, LLC](https://bhron.org). Install anything here with
`brew install bhron-llc/tap/<name>`.

| Name | What it is |
|---|---|
| [apw](#apw) | apw with Bhron's fixes: your regular browser still opens from its Dock icon, apw recovers if its hidden browser quits, and a closed pairing PIN can be requested again. Temporary: retired once the fixes ship in the official apw. |

## apw

[apw](https://github.com/bendews/apw) by Ben Dews, built from [Bhron's fork](https://github.com/Bhron-LLC/apw) with three fixes, each proposed to the official apw:

- apw's hidden browser runs from its own copy of the app, so your regular browser (for example Chrome) still opens from its Dock icon ([bendews/apw#83](https://github.com/bendews/apw/pull/83)).
- If the hidden browser quits, apw stops so `brew services` starts it again, instead of staying up and answering "not authenticated" ([bendews/apw#84](https://github.com/bendews/apw/pull/84)).
- `apw auth request` shows a new PIN even if the last one was closed without entering it ([bendews/apw#85](https://github.com/bendews/apw/pull/85)).

```bash
brew install bhron-llc/tap/apw
brew services start apw
```

Update to the latest fixes with `brew upgrade bhron-llc/tap/apw`. Once all three fixes ship in an official apw release, this formula is retired and you can switch back to `bendews/tap`.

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
