# Compatibility fixtures

The semantic token audit follows Tangled core at
[`9dbdd3ea6d12ac00bc00668b6604b26879f27192`](https://tangled.org/tangled.org/core/tree/9dbdd3ea6d12ac00bc00668b6604b26879f27192/web/src).
The browser fixtures are focused local models of the deployed Svelte frontend,
not a full application snapshot or the retired Go appview.

- `palette.less` loads `std-v1.less`, a local copy of the Catppuccin
  [standard library](https://userstyles.catppuccin.com/lib/std/v1.less), for
  offline compilation. The userstyle keeps its remote import.
- `svelte-tokens.json` lists the 116 semantic color tokens defined by the six
  palette sheets imported from `web/src/theme.css` at the pinned commit.
- `svelte.css` and `controls.css` model representative tokens, utilities, and
  component states. Tailwind directives and application layout rules are
  omitted; the fixtures do not attempt to mirror the entire current app.
- The browser models are based on Tangled core commit
  [`88ab4e0bc9b1f915a27e88bb5e2618c371a07c09`](https://tangled.org/tangled.org/core/tree/88ab4e0bc9b1f915a27e88bb5e2618c371a07c09),
  including `Button.svelte`, `Checkbox.svelte`, `Radio.svelte`, `inputField.ts`,
  `repo/RevId.svelte`, `profile/NetworkVouches.svelte`, `pierre.css`, and
  `logs.css`.

These fixtures test the color interface and representative control states,
not authenticated pages or the Pierre renderer. Set `TANGLED_SVELTE_SOURCE`
to a checkout's `web/src/theme.css` to check its imported palette sheets and
live semantic-token inventory during compilation tests.
