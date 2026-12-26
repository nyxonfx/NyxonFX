# Security policy

## Reporting a vulnerability

Please report security problems privately by email to
**nyxonfx@gmail.com**, not in a public issue or pull request.

Include what you can of:

- the app version (Settings › About) and the platform (Android version,
  phone model);
- what the problem is and what someone could do with it;
- steps to reproduce it, or a proof of concept;
- whether it is already public anywhere.

You will get an answer within a few days. Please give us a reasonable time
to fix it before telling anyone else; we will credit you in the release
notes unless you prefer not to be named.

## Scope

In scope: the NyxonFX app in this repository (the Android UI in
`app/lib/nyx/`, its native code, the public configs engine in
`core/internal/publicbox/` and `core/mobile/`), its build workflows and the
remote config (`remote/config.json`).

Out of scope:

- problems in the upstream Arman VPN code that NyxonFX has not changed:
  please report those to [Arman VPN](https://github.com/armanlife/arman-vpn-client)
  as well;
- the public, third-party VPN servers and subscription lists the app can
  use: they are run by people we do not know, and the app says so;
- Mozilla's, Proton's or other providers' own services.

## Supported versions

Only the latest release gets security fixes. Release APKs are signed with
the project's key; see the README for its fingerprint.
