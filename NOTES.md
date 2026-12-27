# Notes

## 2026-12-27: Ansible become failed
- Error: "Duplicate become password prompt" when running k3s.yml
- Likely cause: Ansible did not handle the sudo-rs password prompt
- Fix: ran with -e ansible_become_exe=/usr/bin/sudo.ws

## 2026-12-27: argocd.yml failed during fact gathering
- Error: object of type 'dict' has no attribute 'env'
- Cause: play-level environment used ansible_facts before facts were collected
- Fix: read HOME with lookup('ansible.builtin.env', 'HOME')

## 2026-12-27: Argo CD chart download timed out
- Error: Helm hit "context deadline exceeded" fetching the chart from GitHub
- Fix: download the chart first with get_url (retries, longer timeout), then install the local file
