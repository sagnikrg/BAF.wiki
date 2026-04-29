
Recomeded Update Path for LTS is version is as always:

* 1. Upgrade **22.04 → 24.04**
* 2. **24.04 → 26.04** → only possible once 26.04 is officially released *and* upgrades are enabled

---

#  Step 1 — Prepare WSL (important)

In WSL, some services don’t behave like a full Linux system, so do this first:

```bash
sudo apt update
sudo apt upgrade -y
sudo apt full-upgrade -y
sudo apt autoremove -y
```

Make sure you have the upgrade tool:

```bash
sudo apt install update-manager-core
```

---

# 🔧 Step 2 — Ensure LTS upgrades are enabled

Edit this file:

```bash
sudo nano /etc/update-manager/release-upgrades
```

Make sure it says:

```bash
Prompt=lts
```

Save and exit.

---

#  Step 3 — Upgrade 22.04 → 24.04

Run:

```bash
sudo do-release-upgrade
```

### If it says no new release found:

WSL sometimes needs:

```bash
sudo do-release-upgrade -d
```

 This `-d` does **NOT mean unstable here** — for LTS transitions it’s often required in WSL before rollout flags flip.

---

#  WSL-specific notes

* You **won’t get systemd prompts** like on a full Ubuntu install
* If it hangs on services → usually safe to continue
* If networking breaks → restart WSL:

  ```powershell
  wsl --shutdown
  ```

---

#  Step 4 — Future: 24.04 → 26.04

Once Ubuntu 26.04 LTS is released **and upgrades are enabled**, you’ll just run again:

```bash
sudo apt update && sudo apt upgrade -y
sudo do-release-upgrade
```

(or `-d` again if needed in WSL)

---

#  Pro tip (WSL users)

Sometimes it's actually cleaner to:

* Install a fresh Ubuntu 24.04 from Microsoft Store