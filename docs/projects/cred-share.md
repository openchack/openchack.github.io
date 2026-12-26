---
title: cred-share
description: "cred-share shares a password, token or file over chat or email, encrypted so only the receiver can read it. No server, no account."
weight: 2
---

# cred-share

**Share a secret over chat or email, encrypted to the receiver.** cred-share is a small command-line tool for when someone needs a password, an API token or a `.env` file and the only channel you share is Slack or email. There is no server and no account: you paste two short messages back and forth, and only the receiver can decrypt the second.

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

- **Text or files, any size:** typed secrets are hidden as you type, and `-file` sends a file. Received files are readable only by you and never overwrite anything.
- **Built on [age](https://age-encryption.org):** X25519 and ChaCha20-Poly1305. The secret, its type and the file name are encrypted and authenticated together, so a damaged or altered message is rejected.
- **A fingerprint to compare:** both sides see a short fingerprint of the receiver's key. Check it on a call or in person, and a key swapped in the chat is caught.

```sh
go install github.com/openchack/cred-share/v2@latest
```

- Source, releases and usage: [github.com/openchack/cred-share](https://github.com/openchack/cred-share)
