# OutClimb Infrastructure

OpenTofu creates OutClimb's infrastructure on DigitalOcean (Toronto, `tor1`) from `tofu/`, and Ansible configures the Droplet to run the app container.

Infrastructure:

- One Ubuntu LTS Droplet
- Reserved IPv4 and IPv6 addresses that survive Droplet rebuilds
- Managed PostgreSQL cluster, reachable only from the Droplet, with a dedicated database and user for the app
- One Spaces bucket for assets
- A Spaces key for the app, scoped to the assets bucket
- Cloud firewall: SSH from anywhere, HTTPS from Cloudflare only

Droplet configuration (`ansible/`): SSH hardening and fail2ban, an `outclimb` login user with Docker and sudo access, automatic security updates with reboots when required, Docker, and the app container serving HTTPS with a Cloudflare Origin CA certificate. A systemd timer pulls the latest app image nightly at 03:00 Chicago time.

Changes are applied by GitHub Actions.

## One-time setup

These must exist before the first run, because OpenTofu cannot create them:

1. **State bucket** — a standard Spaces bucket named `outclimb-tofu-state` in `tor1`.
2. **Assets bucket** — a standard Spaces bucket named `outclimb-assets` in `tor1`. OpenTofu imports it on the first apply.
3. **Spaces access keys**, both with access to all buckets: one with *Full Access* applying, one *Read Only* for planning. 
4. **SSH key(s)** uploaded to the DigitalOcean account, including a dedicated key for CI to run Ansible.
5. **Versioning** on the state bucket, so earlier copies of the Ansible vault can be recovered:
   `aws s3api put-bucket-versioning --endpoint-url https://tor1.digitaloceanspaces.com --bucket outclimb-tofu-state --versioning-configuration Status=Enabled`
6. **Ansible vault** uploaded to the state bucket (see [Secrets](#secrets)).
7. Two GitHub **environments** named `production` and `plan`. For the `production` environment limit it to the `main` branch and add required reviewers to gate applies.
8. **GitHub repository settings:**

   | Kind                  | Name                       | Value                                                   |
   | --------------------- | -------------------------- | ------------------------------------------------------- |
   | Production Env Secret | `DIGITALOCEAN_TOKEN`       | DigitalOcean API token with full access                 |
   | Production Env Secret | `SPACES_ACCESS_KEY_ID`     | Spaces access key with full access                      |
   | Production Env Secret | `SPACES_SECRET_ACCESS_KEY` | Spaces secret key with full access                      |
   | Production Env Secret | `ANSIBLE_SSH_PRIVATE_KEY`  | Private half of the CI SSH key                          |
   | Production Env Secret | `ANSIBLE_VAULT_PASSWORD`   | Password for the Ansible vault                          |
   | Plan Env Secret       | `DIGITALOCEAN_TOKEN`       | DigitalOcean API token with read only access            |
   | Plan Env Secret       | `SPACES_ACCESS_KEY_ID`     | Spaces access key with read only access                 |
   | Plan Env Secret       | `SPACES_SECRET_ACCESS_KEY` | Spaces secret key with read only access                 |
   | Repo Variable         | `SSH_KEY_FINGERPRINTS`     | JSON list of SSH key fingerprints, e.g. `["aa:bb:..."]` |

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

To run Ansible locally (requires Python, the AWS CLI, and the exports above):

```sh
cd ansible
pip install -r requirements.txt
ansible-galaxy collection install -r requirements.yml
scripts/pull-vault.sh
ansible-playbook site.yml --check --diff --ask-vault-pass
```

The playbook reads the Droplet's address and database URI from `tofu output`, so no inventory file needs maintaining.

## Secrets

This repository is public, so the encrypted Ansible vault lives in the private state bucket at `ansible/vault.yml`, not in git. `ansible/vault.example.yml` shows its shape. The vault holds the app's production settings (domains, rate limits, password cost), its secrets, the Cloudflare origin certificates and keys, the mTLS client CA certificate, and the registry token.

Settings tied to the infrastructure (database connection, Spaces key and bucket, TLS paths) come from `tofu output` instead, so they never need copying by hand.

```sh
cd ansible
scripts/pull-vault.sh
ansible-vault edit group_vars/all/vault.yml
scripts/push-vault.sh
```

`push-vault.sh` refuses to upload an unencrypted file. If the vault password leaks, rotating it is not enough: rotate the secrets inside the vault too.

## Access

Ansible, CI, and people log in as `outclimb`, which has sudo and Docker access and the same SSH keys as the Droplet's root account. Root cannot log in over SSH. On a fresh or rebuilt Droplet, where `outclimb` does not exist yet, the playbook falls back to root for that first run.

OpenTofu generates the Droplet's SSH host key and installs it through cloud-init, so the key survives rebuilds. The playbook pins it from `tofu output`; there is no known_hosts entry to maintain.

## Contributing

1. Install git hooks once: `brew install lefthook ansible-lint opentofu && lefthook install`. They check formatting, validate, and lint on each commit.
2. Branch from `main` and make changes. Run `tofu -chdir=tofu fmt -recursive` to fix formatting.
3. Open a pull request and review the plan in the workflow's job summary.
4. Merge to apply.

The database, app schema, asset Spaces bucket and reserved IPs have `prevent_destroy` set. Removing them requires deliberately removing that guard first.
