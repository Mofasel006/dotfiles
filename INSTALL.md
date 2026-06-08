# Fresh Install Restore Guide

## 1. ZRAM
sudo cp system/zram-generator.conf /etc/systemd/
sudo systemctl restart systemd-zram-setup@zram0

## 2. NVMe Rules
sudo cp system/*.rules /etc/udev/rules.d/
sudo udevadm control --reload-rules

## 3. Sysctl
sudo cp system/*.conf /etc/sysctl.d/
sudo sysctl --system

## 4. auto-cpufreq
sudo apt install auto-cpufreq
sudo auto-cpufreq --install

## 5. Firefox
cp firefox/user.js ~/.mozilla/firefox/*.default-release/
mkdir -p ~/.config/environment.d/
echo "MOZ_ENABLE_WAYLAND=1" >> ~/.config/environment.d/envvars.conf

## 6. PSD
sudo apt install profile-sync-daemon
systemctl --user enable psd
systemctl --user start psd

## 7. Verify
bash scripts/check.sh
