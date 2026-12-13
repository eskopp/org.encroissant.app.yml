# GitHub setup

Settings the workflows need. None of them needs a token secret.

## Settings

- **Actions enabled.** Settings, Actions, General, "Allow all actions" or an allow list that contains the actions pinned in the workflows.
- **Allow GitHub Actions to create and approve pull requests.** Settings, Actions, General, Workflow permissions. Without it the update workflow cannot open pull requests. The default token permission can stay on "Read repository contents", because every workflow declares the rights it needs.
- **Dependabot version updates.** `.github/dependabot.yml` keeps the pinned Actions current. Enable Dependabot in the repository settings.
- **Artifact attestations.** Public repositories need no setup. The release job has the required `id-token`, `attestations` and `artifact-metadata` rights.

## Update pull requests

`update.yml` runs every day at 06:00 UTC and on demand. It opens a pull request when upstream publishes a new release. It never publishes a release.

- GitHub does not start the build for pull requests that the built-in token creates. Open the pull request and click "Approve and run workflows", then merge when the build is green.
- Scheduled workflows run only on the default branch, and GitHub disables them after 60 days without repository activity. Run the workflow once by hand to enable it again.
- The checker image and the build image are pinned to digests. See "Pinned references" in the README for how to refresh them.

## Release tags

A tag `v<version>` builds the bundle and publishes it as a release together with `SHA256SUMS` and an attestation. A tag with a hyphen, such as `v0.16.2-test.1`, becomes a pre-release. The version in the tag must match the deb version in the manifest and the newest `<release>` in the metainfo, otherwise the build fails.

Older tags that do not follow this scheme, such as `v-0.0.2`, do not pass the check.

## CI artifacts count as distribution

The build uploads the bundle as a CI artifact only on tags. Any signed-in GitHub user can download the artifacts of a public repository until they expire, so an artifact is a public binary distribution, just like a release.

- Do not push a `v*` tag before the licensing questions in [STATUS.md](STATUS.md) are settled.
- Delete artifacts of test runs: `gh api -X DELETE repos/OWNER/REPO/actions/artifacts/ID`, or in the Actions tab.
- Lower the retention under Settings, Actions, General, Artifact and log retention.

## Optional repository protection

Not configured. A ruleset for `main` that requires the check "Build x86_64 Flatpak" and a ruleset that restricts who can create `v*` tags would make accidental releases harder.
