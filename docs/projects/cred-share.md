---
title: cred-share
description: "A safer way to share a password, token or file over chat or email than pasting it in. No server, no account."
weight: 2
# cred-share has no accent: its name stays in the text colour. No home:
# this page is cred-share's home page.
brand:
  markLight: /brand/cred-share/cred-share-mark.svg
  markDark: /brand/cred-share/cred-share-mark-dark.svg
  # The name centres on the bubble's dots, 0.411 of its height down.
  nameAt: 0.411
---

# cred-share

[![CI](https://github.com/openchack/cred-share/actions/workflows/ci.yml/badge.svg)](https://github.com/openchack/cred-share/actions/workflows/ci.yml)
[![Release](https://github.com/openchack/cred-share/actions/workflows/release.yml/badge.svg)](https://github.com/openchack/cred-share/releases/latest)
[![Coverage](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/openchack/cred-share/badges/coverage.json)](https://github.com/openchack/cred-share/actions/workflows/ci.yml)
[![OpenSSF Scorecard](https://api.securityscorecards.dev/projects/github.com/openchack/cred-share/badge)](https://scorecard.dev/viewer/?uri=github.com/openchack/cred-share)
[![License: Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](https://github.com/openchack/cred-share/blob/main/LICENSE)

**A safer way to share a secret over chat or email.** It's not a secrets manager or a vault. But when someone needs a password, an API token or a `.env` file and the only channel you share is Slack or email, it beats pasting the secret straight in: the chat only ever holds a public key and an encrypted message. There is no server and no account.

{{< diagram src="diagrams/cred-share-exchange.svg" caption="Anyone reading the chat sees only a public key and an encrypted message. Neither one lets them read the secret." >}}
```text
receiver                                  sender
────────                                  ──────
cred-share receive
  → prints  age1qz…  (public key)  ─────▶
                                          cred-share send
                                            paste the key, type the secret
                                   ◀─────   → prints  cs1.YWdl…  (message)
paste the message
  → secret printed, or file saved
```
{{< /diagram >}}

- **Text or files, any size:** typed secrets are hidden as you type, and `-file` sends a file. Received files are readable only by you and never overwrite anything.
- **Built on [age](https://age-encryption.org):** X25519 and ChaCha20-Poly1305. The secret, its type and the file name are encrypted and authenticated together, so a damaged or altered message is rejected.
- **A fingerprint to compare:** both sides see a short fingerprint of the receiver's key. Check it on a call or in person, and a key swapped in the chat is caught.
- **Saved contacts:** `-save alice` keeps the receiver's key, so next time `cred-share send -to alice` is enough and they don't send their key again. A saved name never switches to a different key.

## See it in action

Alice asks Bob for a password. The first time, she sends him her public key and he saves it. The next day only the encrypted message crosses the chat.

![A chat: Alice asks Bob for the staging DB password and Bob asks her to run cred-share receive. Alice posts her public key; Bob runs cred-share send -save alice and posts the encrypted message, which Alice decrypts in her terminal. The next day Bob runs cred-share send -to alice, and only the encrypted message crosses the chat.](/images/cred-share-demo.svg)

## Install

With [Homebrew](https://brew.sh) on macOS or Linux:

```sh
brew install openchack/tap/cred-share
```

Already on 1.x? Run `brew upgrade cred-share`. Version 2 can't read 1.x keys or messages, so both of you need it.

With Go:

```sh
go install github.com/openchack/cred-share/v2@latest
```

Or download a signed build for macOS, Linux or Windows from the [releases page](https://github.com/openchack/cred-share/releases/latest).

Source and usage: [github.com/openchack/cred-share](https://github.com/openchack/cred-share). What's planned and in progress: [cred-share kanban](https://github.com/orgs/openchack/projects/3).

## Good to know

- For secrets you keep or share often, use your team's secrets manager or password manager (Vault, 1Password, Bitwarden) if you have one. cred-share is for a one-off handover.
- The secret is only as safe as the two computers at either end. Anyone with access to the receiver's computer can read the saved file or the screen.
- Someone with access to the chat could swap in their own key. If that matters, compare the fingerprint on a call.
- Rotate the secret after sharing it, if you can.
