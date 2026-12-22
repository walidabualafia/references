# Release and deploy · ref github/release

Tag a version, let GitHub Actions build it, then deploy that exact
build. Replace the words in CAPITALS with your own.

A **tag** names a commit. A **digest** (`sha256:...`) names one exact
image. Tags can be moved to another image, digests cannot, so deploy
by digest.

## 1. Tag the release

Start from a clean, synced `main` (see `ref github/sync`).

```sh
V=v1.2.0                         # the new version
git tag -a $V -m "What changed"
git push origin $V
```

| Bump | When |
|---|---|
| `v1.2.0` to `v1.2.1` | Bug fixes only |
| `v1.2.0` to `v1.3.0` | New features, nothing breaks |
| `v1.2.0` to `v2.0.0` | Existing users must change something |

## 2. Wait for the build

This needs a workflow that runs on version tags.

| Command | What it does |
|---|---|
| `gh run list --limit 5` | Recent runs and their status |
| `gh run watch` | Pick a run and follow it |
| `gh run view --log-failed` | Pick a run and see why it failed |
| `gh run view --web` | Pick a run and open its summary |
| `gh release create $V --generate-notes` | Publish release notes |

## 3. Get the image digest

```sh
IMG=ghcr.io/OWNER/REPO
docker buildx imagetools inspect ${IMG}:${V} \
  --format '{{.Manifest.Digest}}'
```

No Docker on this machine? Ask one that has it:

```sh
ssh HOST docker buildx imagetools inspect ${IMG}:${V} |
  awk '/^Digest/ {print $2}'
```

`denied` or `unauthorized` means the package is private. Log in with
`docker login ghcr.io` and a token that has `read:packages`.

## 4. Pin and deploy

Put the digest wherever the project keeps its deployed version, such
as a Compose file:

```yaml
image: ghcr.io/OWNER/REPO@sha256:DIGEST
```

1. Preview the change if the deploy tool can (`plan`, `--dry-run`).
2. Deploy.
3. Check that it is healthy: `docker ps`, `docker logs --tail 20 NAME`.
4. Commit the pin, so Git records what is running.

## Roll back

Restore the last good pin, then deploy again.

```sh
git log --oneline -- PIN_FILE
git restore --source=COMMIT -- PIN_FILE
```

## Tag mistakes

| Command | What it does |
|---|---|
| `git tag -n` | List tags with their messages |
| `git show $V --stat` | Which commit a tag points to |
| `git tag -d $V` | Delete a tag locally |
| `git push origin --delete $V` | Delete it on GitHub |

Once a version has been published, leave it alone and release the
next one instead of reusing its number.
