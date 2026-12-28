# Licensing and the License Key

How Handsontable DataGrid is licensed, which keys block the grid, and where the key goes.

## License kinds and plans

- A free trial for evaluation, paid for commercial use, and a free license that qualifying non-commercial projects (such as teaching or academic research) apply for through the [sponsorship program](https://handsontable.com/sponsorship/).
- Per-developer annual license, offline validation (no server connection). Validation stays offline for every key kind.
- Entitlement license keys are also supported (v18.1+). **v19.0+:** an entitlement key can name a tier. There is one tier, Professional, and it includes every feature; a key that names no tier, as every key issued before 19.0, also turns on every feature.
- Plans on the [pricing page](https://handsontable.com/pricing): Trial (free, 45 days) and Enterprise (commercial). The price depends on the number of end users, so ask Sales for a quote.

## Getting a key

Do not invent a key or reuse one from old code. Ask the user for theirs, and if they have none, point them to:

| Use | Where | What happens |
| --- | --- | --- |
| Evaluation | [Trial form](https://handsontable.com/evaluation/) | The key arrives by email, usually within a few minutes. The trial runs once and cannot be renewed. |
| Non-commercial (education, research, study, personal) | [Sponsorship program](https://handsontable.com/sponsorship/) | Each application is reviewed by hand. An approved key is valid for one year and shows the "Powered by Handsontable DataGrid" bar. |
| Commercial | [Sales Team](https://handsontable.com/get-a-quote) | A commercial license. |

The `non-commercial-and-evaluation` key depends on the version: v18.x and earlier still accept it, so an existing project that uses it keeps working. From v19.0 it is not a valid key. Check the installed version in `package.json` before you suggest it, and on v19.0 or later never suggest it.

## What blocks the grid

- **v18.1+: a missing or invalid `licenseKey` blocks the grid** with a modal that cannot be closed (v18.0 showed only a notice below the grid). This typically bites environments where the notice used to be ignored — local dev, CI, end-to-end test suites, Storybook and demo builds. Pass a valid key to every instance in every environment: a trial key for evaluation, a commercial key, or the free license for non-commercial projects.
- **v19.0+: the `non-commercial-and-evaluation` key is removed and counts as an invalid key.** It, and its second form `ht68e-1f2b7-47158-70b05-0842f`, read as invalid, so a lock screen covers the grid; v18.x and earlier still accept both.
- An expired commercial key (perpetual past its maintenance date, or a lapsed subscription) never blocks — a notice appears below the grid and in the console while every feature keeps working. v18.1 also detects expired keys again — in v18.0 that detection silently never ran — so expired-key notices reappear after upgrading.
- A **trial** key is different: after its expiration date a message appears, and once the grace period stored in the key also passes, a blocking screen replaces the grid.
- **v19.0+:** a key whose license terms ask for it shows a "Powered by Handsontable DataGrid" bar below the grid, and no option turns it off; a trial key follows the same rule.
- **v19.0+: entitlement license keys are checked more strictly.** Pass the whole key exactly as issued: the text and the bracketed block, with nothing after the block. Spaces and line breaks inside it are ignored.

## Passing the key

- **License key in snippets:** the snippets in this skill carry the key as a commented-out line (`// licenseKey: 'your-license-key'`), as the official docs do. Uncomment it and use your own key; without a key the grid shows a blocking screen.
- **`licenseKey` is read once at initialization** — passing a new one through `updateSettings()` does not re-evaluate it; recreate the instance instead (v19.0+: only the tiers a key names are read again from a key passed through `updateSettings()`; the license status and its notices still need a new instance).
- **`NON_COMMERCIAL_LICENSE` (Angular) holds the removed key**: from v19.0 the `@handsontable/angular-wrapper` constant `NON_COMMERCIAL_LICENSE` is deprecated, because it holds the `non-commercial-and-evaluation` key, and it will be removed in v20.0. Pass your own key through `licenseKey` in `GridSettings`, or through the `license` field of `HOT_GLOBAL_CONFIG`.

## Checking a key

Run `license-doctor.mjs` (Helper Scripts in `SKILL.md`) to see the state the installed version assigns
to a key and whether it blocks the grid.

Release-by-release license changes (18.1, 18.1.2, 19.0) are in `references/version-history.md`.
