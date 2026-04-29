
Recomeded Update Flow between LTS versions is, as always:

* 1. Upgrade **22.04 → 24.04**
* 2. **24.04 → 26.04** → etc

---

#  Step 0 — Check current version:

### 1. Most common (recommended)

```bash
lsb_release -a
```

This will show detailed info including:

* Distributor ID
* Description
* Release (version number)
* Codename

### 2. Quick version only

```bash
lsb_release -d
```

### 3. Using system file

```bash
cat /etc/os-release
```

This is very reliable and works even if `lsb_release` isn’t installed.

### 4. Kernel version (different but often useful)

```bash
uname -r
```


# Step 1 — Prepare WSL (important)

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

# Step 2 — Ensure LTS upgrades are enabled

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

# Step 3 — Upgrade 22.04 → 24.04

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

# Step 4 — Future: 24.04 → 26.04

Once Ubuntu 26.04 LTS is released **and upgrades are enabled**, you’ll just run again:

```bash
sudo apt update && sudo apt upgrade -y
sudo do-release-upgrade
```

(or `-d` again if needed in WSL)

---


# Further Commands:


To check your **WSL version** (both the overall WSL and each distro), run these in your Windows terminal (PowerShell or CMD):

### 1. Check WSL version (global)

```bash
wsl --version
```

This shows the installed WSL version (WSL 1 or WSL 2 system + kernel info).

---

### 2. Check which version your distro is using

```bash
wsl -l -v
```

Example output:

```
  NAME      STATE           VERSION
* Ubuntu    Running         2
```

Here, `VERSION` = **1 or 2** (this is what matters for performance/features).

---

### 3. Inside Ubuntu (just to confirm OS version)

Since you said you're on 22.04:

```bash
lsb_release -a
```

or

```bash
cat /etc/os-release
```

