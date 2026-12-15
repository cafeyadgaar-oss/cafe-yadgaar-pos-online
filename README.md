# Cafe Yadgaar POS - Online Edition

The same Cafe Yadgaar POS (Node.js 22.5+, built-in SQLite, no npm packages), set up so it can be opened
from anywhere through a free, permanent internet link like `https://cafe-yadgaar.your-name.ts.net`.

The POS and its database stay on the shop PC, so billing, the printer and the cash drawer keep working
even when the shop internet is down. The internet link is made by **Tailscale Funnel** (free).

## Put the POS online (one time, on the shop PC)

1. **Change the admin password** in the POS (Users). `admin123` is refused over the internet.
2. Install **Tailscale** from https://tailscale.com/download/windows and sign in with Google.
3. In https://login.tailscale.com/admin/machines rename this PC to `cafe-yadgaar` (this becomes your link name).
4. In https://login.tailscale.com/admin/dns press **Enable HTTPS**.
5. Double-click **Go-Online.bat**. It prints your link. Open it on your phone from any internet.

To turn the link off, double-click **Go-Offline.bat**.

Keep the shop PC on: Windows Settings > Power > Sleep = Never, and start the POS and Tailscale with Windows.

## What is different from the local edition (v1.7.0)

- Login lock works per visitor when used over the internet (one stranger cannot lock everyone out).
- The default password `admin123` cannot be used over the internet.
- Extra browser security headers (no framing, HTTPS-only over the link).
- New installs check for updates from `cafeyadgaar-oss/cafe-yadgaar-pos-online`.

## Updates

Repository layout (must stay at the top level for the in-app updater): `server.js`, `package.json`, `public/`.
To release a change: edit, raise `version` in `package.json`, commit and push. In the POS open
Backup & Updates, set the repository to `cafeyadgaar-oss/cafe-yadgaar-pos-online`, and press Update now.
