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

Thakku asks Makku for a password. The first time, Thakku sends a public key and Makku saves it. The next day Thakku asks for a file, and only the encrypted message crosses the chat.

![A chat between Thakku and Makku above their two terminals. Thakku asks Makku for the staging DB password, and Makku suggests cred-share. Thakku runs cred-share receive and posts the public key in the chat; Makku says they're encrypting it so only Thakku's private key can open it, runs cred-share send --save thakku, types the password, and posts the encrypted message, which Thakku pastes into the waiting terminal to see the password. The next day Thakku asks for the orders service's staging .env file: Makku runs cred-share send thakku -f, with no key to ask for since it was saved, and Thakku saves the file with cred-share receive. Only a public key and encrypted messages ever cross the chat.](/images/cred-share-demo.svg)

- **Text or files, any size:** typed secrets are hidden as you type, and `-f` sends a file. Received files are readable only by you and never overwrite anything.
- **Built on [age](https://age-encryption.org):** X25519 and ChaCha20-Poly1305. The secret, its type and the file name are encrypted and authenticated together, so a damaged or altered message is rejected.
- **Saved contacts:** `--save thakku`, or `cred-share contacts add thakku KEY`, keeps the receiver's key, so next time `cred-share send thakku` is enough and they don't send their key again. A saved name never switches to a different key.
- **GitHub and GitLab keys:** `cred-share send gh:thakku` encrypts to the SSH keys Thakku already publishes on GitHub (`gl:thakku` for GitLab), so they don't have to send a key first. If those keys change later, cred-share warns you and asks first.
- **Templates:** `cred-share send thakku -t db` asks for a database login's fields one by one (DB URL, host, port, database, username, password) and sends them labelled. There are also `userpass`, `api`, `aws`, `oauth` and `ssh`, and every field is optional.
- **One-time keys:** `cred-share receive --once` makes a key that opens one message and is then deleted, so a message left in a chat can't be opened later.
- **Post-quantum keys, if you want them:** `cred-share keygen --pq` (or `receive --once --pq`) uses age's hybrid ML-KEM-768 + X25519 key, so a chat log kept for years stays closed even to a future quantum computer. The public key is 1,959 characters; a chat that wraps it is fine.

## Install

{{< tabs >}}
{{% tab "macOS" %}}
With [Homebrew](https://brew.sh) (also works on Linux):

```sh
brew install openchack/tap/cred-share
```
{{% /tab %}}
{{% tab "Ubuntu, Debian" %}}
```sh
curl -LO https://github.com/openchack/cred-share/releases/latest/download/cred-share_linux_amd64.deb
sudo apt install ./cred-share_linux_amd64.deb
```

On ARM, use `arm64` in place of `amd64`. To upgrade, run the same commands again.
{{% /tab %}}
{{% tab "Red Hat, Fedora" %}}
On Red Hat, Fedora, Rocky or AlmaLinux:

```sh
sudo dnf install https://github.com/openchack/cred-share/releases/latest/download/cred-share_linux_amd64.rpm
```

On ARM, use `arm64` in place of `amd64`. To upgrade, run the same command again.
{{% /tab %}}
{{% tab "Windows" %}}
With [Scoop](https://scoop.sh):

```powershell
scoop bucket add openchack https://github.com/openchack/scoop-bucket
scoop install cred-share
```

Upgrade with `scoop update cred-share`.
{{% /tab %}}
{{% tab "Go" %}}
On any system with Go:

```sh
go install github.com/openchack/cred-share/v2@latest
```
{{% /tab %}}
{{< /tabs >}}

Or download a signed build for macOS, Linux or Windows from the [releases page](https://github.com/openchack/cred-share/releases/latest), and update it later with `cred-share update`. Already on 1.x? Upgrade the same way you installed. Version 2 can't read 1.x keys or messages, so both of you need it.

Source and usage: [github.com/openchack/cred-share](https://github.com/openchack/cred-share). What's planned and in progress: [cred-share kanban](https://github.com/orgs/openchack/projects/3).

## Send to GitHub or GitLab keys

GitHub and GitLab publish each user's SSH public keys, and cred-share can encrypt to them:

```sh
cred-share send gh:thakku                    # https://github.com/thakku.keys
cred-share send gl:thakku@git.example.com    # a self-hosted GitLab
cred-share send gh:thakku --save thakku      # and save the keys as thakku
```

The receiver runs `cred-share receive` as usual: it tries `~/.ssh/id_ed25519` and `~/.ssh/id_rsa`, and asks for the passphrase if the key has one. `ssh-ed25519` and `ssh-rsa` keys work; hardware (`sk-`) and ECDSA keys don't.

`gh` and `gl` are key stores set in `~/.cred-share/config`. Point them at your own GitHub Enterprise or GitLab, add stores and aliases, or choose a default store for a bare name like `cred-share send thakku`. `cred-share config` prints the settings in use, and `cred-share config init` writes the defaults to edit. The default store is `local`, your saved contacts, so a typo in a name never encrypts to a stranger's keys.

## With AI agents

An AI coding agent reads the output of every command it runs, and that output goes into the model's context, the transcript and the provider's logs. cred-share can hand a secret to an agent, or take one from it, without the secret ever being in that output:

```sh
# A one-time key to give the sender
cred-share receive --once
# The secret goes to a file, not the output
cred-share receive cs1.… -o db-password.txt
# Or straight into a command's environment
cred-share run cs1.… -e DB_PASSWORD -- ./migrate
# Send a secret the agent made, without seeing it
cred-share send thakku -f token.txt
```

With output to a pipe, as an agent reads it, `receive` won't print a text secret unless you add `--print`. For agents that use MCP, `cred-share mcp` offers the same as tools that never return a secret (`claude mcp add cred-share -- cred-share mcp`).

The chat, the transcript and the logs only ever hold public keys and encrypted messages. But anything on the agent's computer that can read `~/.cred-share`, or the saved file, can read the secret, the agent included. Copy the [instructions for your agent](https://github.com/openchack/cred-share/blob/main/docs/agent-instructions.md) into your project's `AGENTS.md` or `CLAUDE.md` so it keeps away.

## Good to know

- For secrets you keep or share often, use your team's secrets manager or password manager (Vault, 1Password, Bitwarden) if you have one. cred-share is for a one-off handover.
- The secret is only as safe as the two computers at either end. Anyone with access to the receiver's computer can read the saved file or the screen.
- Someone with access to the chat could swap in their own key. Fingerprints are opt-in: if that matters, add `--fingerprint` to `receive` and `send`, and compare the fingerprints on a call.
- Rotate the secret after sharing it, if you can.
- Once a week, cred-share asks GitHub for the latest version when you run it in a terminal, and tells you if there's a newer one. Nothing about you or your secrets is sent. Set `CRED_SHARE_NO_UPDATE_CHECK=1` to turn it off.
