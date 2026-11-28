#!/system/bin/sh
# RMX3511 runtime kernel tuning (runs once on sys.boot_completed=1 via
# init.rmx3511.kernel_tuning.rc). Every write is guarded so a missing
# node never aborts the script.

# schedutil: ramp up fast, ramp down slowly on every cluster
for policy in /sys/devices/system/cpu/cpufreq/policy*; do
    [ -d "$policy/schedutil" ] || continue
    echo 200 > "$policy/schedutil/up_rate_limit_us" 2>/dev/null
    echo 40000 > "$policy/schedutil/down_rate_limit_us" 2>/dev/null
done

# uclamp: guarantee some capacity for foreground (top-app) tasks
if [ -f /dev/cpuctl/top-app/cpu.uclamp.min ]; then
    echo 40 > /dev/cpuctl/top-app/cpu.uclamp.min 2>/dev/null
fi

# eMMC: bigger readahead + lowest-latency scheduler available
for blk in /sys/block/mmcblk*; do
    case "$blk" in
        *boot*|*rpmb*) continue ;;
    esac
    [ -f "$blk/queue/read_ahead_kb" ] || continue
    echo 2048 > "$blk/queue/read_ahead_kb" 2>/dev/null
    if cat "$blk/queue/scheduler" 2>/dev/null | grep -qw kyber; then
        echo kyber > "$blk/queue/scheduler" 2>/dev/null
    elif cat "$blk/queue/scheduler" 2>/dev/null | grep -qw mq-deadline; then
        echo mq-deadline > "$blk/queue/scheduler" 2>/dev/null
    fi
done

# net: BBR when the kernel has it, no slow-start-after-idle
if grep -qw bbr /proc/sys/net/ipv4/tcp_available_congestion_control 2>/dev/null; then
    echo bbr > /proc/sys/net/ipv4/tcp_congestion_control 2>/dev/null
fi
echo 0 > /proc/sys/net/ipv4/tcp_slow_start_after_idle 2>/dev/null

exit 0
