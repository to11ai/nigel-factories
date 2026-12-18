# Can the rooftop garden open on Saturday?

Someone proposes opening from 09:00 to noon. The [process](project.yaml)
receives the hours as a signal and asks an approver to review those hours.
Only one of the two test cases supplies an answer.

## Install once with network access

Run as a non-root user on Linux x86-64 with Node.js 26.15.1, pnpm 11.29.0,
a POSIX shell, curl, GNU tar with gzip, coreutils and sed. Start in the root
of a clean `nigel-factories` checkout. Choose an unused installation directory:

```sh
sh starter/install.sh "$HOME/garden-cli"
export PATH="$HOME/garden-cli:$PATH"
```

The [installer](install.sh) pins the public nigel source archive by commit and
SHA-256. It verifies the download before extracting the CLI runtime and
installing production dependencies from the enclosed frozen lockfile, with
install scripts disabled. You don't need an engine checkout or a global nigel
installation. If verification fails, stop and check the archive against the
pin. Use a fresh directory for a retry.

## Run offline

```sh
nigel validate starter
nigel test starter --json
```

Validation checks the definition. The test command starts a temporary database
(embedded-postgres 18.7.0-beta.19), simulates the answers and checks each
task's history. It needs no credentials, model or running service.

Both commands should exit 0. Look for `complete: true`, `ok: true` and
`passed: 2` out of `total: 2`. Compare `actual` with `expected`:

| Case | Path | Final state |
| --- | --- | --- |
| [approved](tests/approved.yaml) | proposal → review | finished |
| [pending](tests/pending.yaml) | proposal → review | waiting at review |

## Catch a wrong expectation

Remove the approval in a temporary copy but keep the expectation `finished`:

```sh
trial=$(mktemp -d)
mkdir "$trial/tests"
cp starter/project.yaml "$trial/"
sed '/review: approve/d' starter/tests/approved.yaml > "$trial/tests/approved.yaml"
nigel test "$trial" --json
```

Expect exit **1**, `complete: true`, zero of one passed and a `state` mismatch:
the task is still `waiting` at `review`. A setup or validation error does not
count. Run `nigel test starter --json` again to see both original cases pass.

## Provenance

The garden proposal, hours and scripted responses are original synthetic
fixtures by the nigel-factories contributors, covered by [Apache 2.0](../LICENSE).
They contain no third-party assets or additional attribution requirements.

Last verified engine: [6071154586f8b26786dc789a303e7a99119f6e21](https://github.com/to11ai/nigel/commit/6071154586f8b26786dc789a303e7a99119f6e21).
The installed archive's SHA-256 is `d3c483107c48bf2acd2336b41a4bea58ec76ed920df6b6d4e0aa596ca6bf0491`.
