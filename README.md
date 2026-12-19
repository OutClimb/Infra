# OutClimb Infrastructure

OpenTofu configuration for OutClimb's infrastructure on DigitalOcean (Toronto, `tor1`):

- One Ubuntu LTS Droplet with weekly backups
- Reserved IPv4 and IPv6 addresses that survive Droplet rebuilds
- Managed PostgreSQL cluster, reachable only from the Droplet, with a dedicated database and user for the app
- Two Spaces buckets: assets, and Cold Storage for database backups
- A Spaces key for the app, scoped to the assets bucket
- Cloud firewall: SSH from anywhere, HTTPS from Cloudflare only

Changes are applied by GitHub Actions. Pull requests run a plan; merges to `main` apply.

## One-time setup

These must exist before the first run, because OpenTofu cannot create them:

1. **State bucket** — a standard Spaces bucket named `outclimb-tofu-state` in `tor1`.
2. **Assets bucket** — a standard Spaces bucket named `outclimb-assets` in `tor1`. OpenTofu imports it on the first apply.
3. **Database backups bucket** — a *Cold Storage* Spaces bucket named `outclimb-db-backup` in `tor1`, created in the Control Panel (the API cannot create Cold Storage buckets). OpenTofu imports it on the first apply.
4. **Spaces access key** with *Full Access*. It is used for both the state backend and managing the buckets.
5. **SSH key(s)** uploaded to the DigitalOcean account.
6. **GitHub repository settings:**

   | Kind     | Name                           | Value                                                    |
   | -------- | ------------------------------ | -------------------------------------------------------- |
   | Secret   | `DIGITALOCEAN_TOKEN`           | DigitalOcean API token                                   |
   | Secret   | `SPACES_ACCESS_KEY_ID`         | Spaces access key                                        |
   | Secret   | `SPACES_SECRET_ACCESS_KEY`     | Spaces secret key                                        |
   | Variable | `SSH_KEY_FINGERPRINTS`         | JSON list of SSH key fingerprints, e.g. `["aa:bb:..."]`  |

7. A GitHub **environment** named `production` (add required reviewers to gate applies).

## Working locally

```sh
export DIGITALOCEAN_TOKEN=...
export SPACES_ACCESS_KEY_ID=... SPACES_SECRET_ACCESS_KEY=...
export AWS_ACCESS_KEY_ID=$SPACES_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY=$SPACES_SECRET_ACCESS_KEY
export TF_VAR_ssh_key_fingerprints='["aa:bb:..."]'

tofu -chdir=tofu init
tofu -chdir=tofu plan
```

Avoid applying locally; let the workflow apply so there is a single writer to state.

## Contributing

1. Install git hooks once: `brew install lefthook && lefthook install`. They check formatting and validate on each commit.
2. Branch from `main` and make changes. Run `tofu fmt -recursive` to fix formatting.
3. Open a pull request and review the plan in the workflow's job summary.
4. Merge to apply.

The database, Spaces buckets and reserved IPs have `prevent_destroy` set. Removing them requires deliberately removing that guard first.
