#!/bin/bash
# DCL DC253D - Complete System Health Check

echo "=================================================="
echo "  DCL DC253D — God Level Check"
echo "  $(date)"
echo "=================================================="

echo ""
echo "── MEMORY CONFIG ──────────────────────────────"
echo -n "swappiness        : "; sysctl -n vm.swappiness
echo -n "vfs_cache_pressure: "; sysctl -n vm.vfs_cache_pressure
echo -n "overcommit_memory : "; sysctl -n vm.overcommit_memory
echo -n "overcommit_ratio  : "; sysctl -n vm.overcommit_ratio
echo -n "oom_kill_alloc    : "; sysctl -n vm.oom_kill_allocating_task
echo -n "dirty_bg_ratio    : "; sysctl -n vm.dirty_background_ratio
echo -n "dirty_ratio       : "; sysctl -n vm.dirty_ratio
echo -n "dirty_writeback   : "; sysctl -n vm.dirty_writeback_centisecs
echo -n "dirty_expire      : "; sysctl -n vm.dirty_expire_centisecs

echo ""
echo "── ZRAM ────────────────────────────────────────"
zramctl
echo ""
free -h

echo ""
echo "── NVMe SCHEDULER ──────────────────────────────"
for dev in /sys/block/nvme*; do
  name=$(basename $dev)
  sched=$(cat $dev/queue/scheduler 2>/dev/null)
  ahead=$(cat $dev/queue/read_ahead_kb 2>/dev/null)
  echo "$name scheduler : $sched"
  echo "$name readahead : ${ahead} KB"
done

echo ""
echo "── CPU GOVERNOR ────────────────────────────────"
for cpu in /sys/devices/system/cpu/cpu[0-7]; do
  name=$(basename $cpu)
  gov=$(cat $cpu/cpufreq/scaling_governor 2>/dev/null)
  epp=$(cat $cpu/cpufreq/energy_performance_preference 2>/dev/null)
  freq=$(cat $cpu/cpufreq/scaling_cur_freq 2>/dev/null)
  freq_mhz=$((freq/1000))
  echo "$name: governor=$gov | epp=$epp | ${freq_mhz}MHz"
done

echo ""
echo "── TURBO BOOST ─────────────────────────────────"
turbo=$(cat /sys/devices/system/cpu/intel_pstate/no_turbo 2>/dev/null)
if [ "$turbo" = "1" ]; then
  echo "Turbo Boost: OFF (good - battery safe)"
else
  echo "Turbo Boost: ON"
fi

echo ""
echo "── TEMPERATURE ─────────────────────────────────"
sensors 2>/dev/null | grep -E "(Core|temp|Package)" | head -12

echo ""
echo "── BATTERY ─────────────────────────────────────"
BAT=/sys/class/power_supply/BAT0
echo -n "Status     : "; cat $BAT/status 2>/dev/null
echo -n "Capacity   : "; cat $BAT/capacity 2>/dev/null; echo "%"
echo -n "Stop thresh: "; cat $BAT/charge_control_end_threshold 2>/dev/null || echo "Not supported (BIOS needed)"
echo -n "Power now  : "; python3 -c "v=open('$BAT/power_now').read().strip(); print(f'{int(v)/1000000:.2f} W')" 2>/dev/null || echo "N/A"

echo ""
echo "── SERVICES ────────────────────────────────────"
services=("auto-cpufreq" "psd" "fstrim.timer" "tlp" "system76-power" "thermald")
for svc in "${services[@]}"; do
  status=$(systemctl is-active $svc 2>/dev/null)
  enabled=$(systemctl is-enabled $svc 2>/dev/null)
  printf "%-20s active=%-10s enabled=%s\n" "$svc" "$status" "$enabled"
done

echo ""
echo "── NETWORK (BBR) ───────────────────────────────"
echo -n "congestion_control: "; sysctl -n net.ipv4.tcp_congestion_control
echo -n "default_qdisc     : "; sysctl -n net.core.default_qdisc
echo -n "tcp_fastopen      : "; sysctl -n net.ipv4.tcp_fastopen

echo ""
echo "── SWAP SUMMARY ────────────────────────────────"
swapon --show

echo ""
echo "── KERNEL SAFETY ───────────────────────────────"
echo -n "panic timeout     : "; sysctl -n kernel.panic
echo -n "panic_on_oops     : "; sysctl -n kernel.panic_on_oops
echo -n "sysrq             : "; sysctl -n kernel.sysrq

echo ""
echo "── CONFLICTS CHECK ─────────────────────────────"
tlp_active=$(systemctl is-active tlp 2>/dev/null)
acpufreq_active=$(systemctl is-active auto-cpufreq 2>/dev/null)
s76_active=$(systemctl is-active system76-power 2>/dev/null)

if [ "$tlp_active" = "active" ] && [ "$acpufreq_active" = "active" ]; then
  echo "CONFLICT: TLP + auto-cpufreq both running!"
else
  echo "No TLP/auto-cpufreq conflict"
fi

if [ "$s76_active" = "active" ] && [ "$acpufreq_active" = "active" ]; then
  echo "system76-power + auto-cpufreq: co-existing (normal for Pop!_OS)"
else
  echo "system76-power: $s76_active"
fi

echo ""
echo "── PSD (Firefox RAM) ───────────────────────────"
psd p 2>/dev/null | grep -E "(active|size|browser)" | head -5

echo ""
echo "=================================================="
echo "  Check complete"
echo "=================================================="
