#! /vendor/bin/sh

# Copyright (c) 2012-2013, 2016-2019, The Linux Foundation. All rights reserved.
#
# Redistribution and use in source and binary forms, with or without
# modification, are permitted provided that the following conditions are met:
#     * Redistributions of source code must retain the above copyright
#       notice, this list of conditions and the following disclaimer.
#     * Redistributions in binary form must reproduce the above copyright
#       notice, this list of conditions and the following disclaimer in the
#       documentation and/or other materials provided with the distribution.
#     * Neither the name of The Linux Foundation nor
#       the names of its contributors may be used to endorse or promote
#       products derived from this software without specific prior written
#       permission.
#
# THIS SOFTWARE IS PROVIDED "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES,
# INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NON-INFRINGEMENT ARE DISCLAIMED.  IN NO
# EVENT SHALL THE COPYRIGHT OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT,
# INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING,
# BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
# DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY
# OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING
# NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE,
# EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
#

target=`getprop ro.board.platform`

case "$target" in
    "sdm845")
        echo f > /proc/irq/default_smp_affinity

        # Core control parameters
        echo 0 > /sys/devices/system/cpu/cpu4/core_ctl/min_cpus
        echo 60 > /sys/devices/system/cpu/cpu4/core_ctl/busy_up_thres
        echo 30 > /sys/devices/system/cpu/cpu4/core_ctl/busy_down_thres
        echo 100 > /sys/devices/system/cpu/cpu4/core_ctl/offline_delay_ms
        echo 1 > /sys/devices/system/cpu/cpu4/core_ctl/is_big_cluster
        echo 4 > /sys/devices/system/cpu/cpu4/core_ctl/task_thres

        # Scheduler parameters
        echo 95 > /proc/sys/kernel/sched_upmigrate
        echo 85 > /proc/sys/kernel/sched_downmigrate
        echo 100 > /proc/sys/kernel/sched_group_upmigrate
        echo 95 > /proc/sys/kernel/sched_group_downmigrate
        echo 1 > /proc/sys/kernel/sched_walt_rotate_big_tasks
        echo 0 > /proc/sys/kernel/sched_autogroup_enabled

        # Little cluster governor
        echo "schedutil" > /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor
        echo 500 > /sys/devices/system/cpu/cpu0/cpufreq/schedutil/up_rate_limit_us
        echo 20000 > /sys/devices/system/cpu/cpu0/cpufreq/schedutil/down_rate_limit_us
        echo 1209600 > /sys/devices/system/cpu/cpu0/cpufreq/schedutil/hispeed_freq
        echo 1 > /sys/devices/system/cpu/cpu0/cpufreq/schedutil/pl
        echo 576000 > /sys/devices/system/cpu/cpu0/cpufreq/scaling_min_freq

        # Big cluster governor
        echo "schedutil" > /sys/devices/system/cpu/cpu4/cpufreq/scaling_governor
        echo 500 > /sys/devices/system/cpu/cpu4/cpufreq/schedutil/up_rate_limit_us
        echo 10000 > /sys/devices/system/cpu/cpu4/cpufreq/schedutil/down_rate_limit_us
        echo 1574400 > /sys/devices/system/cpu/cpu4/cpufreq/schedutil/hispeed_freq
        echo 1 > /sys/devices/system/cpu/cpu4/cpufreq/schedutil/pl
        echo 825600 > /sys/devices/system/cpu/cpu4/cpufreq/scaling_min_freq

        # Power debug permissions
        chown radio.system /sys/module/qpnp_power_on/parameters/reset_enabled
        chown radio.system /sys/module/qpnp_power_on/parameters/wake_enabled
        chown radio.system /sys/module/lpm_levels/parameters/secdebug
        chmod 664 /sys/module/qpnp_power_on/parameters/reset_enabled
        chmod 664 /sys/module/qpnp_power_on/parameters/wake_enabled
        chmod 664 /sys/module/lpm_levels/parameters/secdebug
        chown radio.system /sys/power/volkey_wakeup
        chmod 0660 /sys/power/volkey_wakeup

        # DDR, L3, LLC and schedutil permissions for PowerHAL
        for dev in l3-cpu0 l3-cpu4 memlat-cpu0 memlat-cpu4 llccbw mincpubw; do
            chown root.system /sys/class/devfreq/soc:qcom,$dev/available_frequencies
            chown root.system /sys/class/devfreq/soc:qcom,$dev/min_freq
            chown root.system /sys/class/devfreq/soc:qcom,$dev/max_freq
            chmod 664 /sys/class/devfreq/soc:qcom,$dev/min_freq
            chmod 664 /sys/class/devfreq/soc:qcom,$dev/max_freq
        done

        for cpu in cpu0 cpu4; do
            chown root.system /sys/devices/system/cpu/$cpu/cpufreq/schedutil/up_rate_limit_us
            chown root.system /sys/devices/system/cpu/$cpu/cpufreq/schedutil/down_rate_limit_us
            chown root.system /sys/devices/system/cpu/$cpu/cpufreq/schedutil/hispeed_freq
            chown root.system /sys/devices/system/cpu/$cpu/cpufreq/schedutil/hispeed_load
            chown root.system /sys/devices/system/cpu/$cpu/cpufreq/schedutil/pl
            chmod 664 /sys/devices/system/cpu/$cpu/cpufreq/schedutil/up_rate_limit_us
            chmod 664 /sys/devices/system/cpu/$cpu/cpufreq/schedutil/down_rate_limit_us
            chmod 664 /sys/devices/system/cpu/$cpu/cpufreq/schedutil/hispeed_freq
            chmod 664 /sys/devices/system/cpu/$cpu/cpufreq/schedutil/hispeed_load
            chmod 664 /sys/devices/system/cpu/$cpu/cpufreq/schedutil/pl
        done

        # Bus-DCVS
        for cpubw in /sys/class/devfreq/*qcom,cpubw*; do
            echo "bw_hwmon" > $cpubw/governor
            echo 50 > $cpubw/polling_interval
            echo "2288 4577 6500 8132 9155 10681" > $cpubw/bw_hwmon/mbps_zones
            echo 4 > $cpubw/bw_hwmon/sample_ms
            echo 50 > $cpubw/bw_hwmon/io_percent
            echo 20 > $cpubw/bw_hwmon/hist_memory
            echo 10 > $cpubw/bw_hwmon/hyst_length
            echo 0 > $cpubw/bw_hwmon/guard_band_mbps
            echo 250 > $cpubw/bw_hwmon/up_scale
            echo 1600 > $cpubw/bw_hwmon/idle_mbps
        done

        for llccbw in /sys/class/devfreq/*qcom,llccbw*; do
            echo "bw_hwmon" > $llccbw/governor
            echo 50 > $llccbw/polling_interval
            echo "1720 2929 3879 5931 6881" > $llccbw/bw_hwmon/mbps_zones
            echo 4 > $llccbw/bw_hwmon/sample_ms
            echo 80 > $llccbw/bw_hwmon/io_percent
            echo 20 > $llccbw/bw_hwmon/hist_memory
            echo 10 > $llccbw/bw_hwmon/hyst_length
            echo 0 > $llccbw/bw_hwmon/guard_band_mbps
            echo 250 > $llccbw/bw_hwmon/up_scale
            echo 1600 > $llccbw/bw_hwmon/idle_mbps
        done

        for memlat in /sys/class/devfreq/*qcom,memlat-cpu* /sys/class/devfreq/*qcom,l3-cpu*; do
            echo "mem_latency" > $memlat/governor
            echo 10 > $memlat/polling_interval
            echo 400 > $memlat/mem_latency/ratio_ceil
        done

        for l3cdsp in /sys/class/devfreq/*qcom,l3-cdsp*; do
            echo "userspace" > $l3cdsp/governor
            chown -h system $l3cdsp/userspace/set_freq
        done

        echo 4000 > /sys/class/devfreq/soc:qcom,l3-cpu4/mem_latency/ratio_ceil

        echo "compute" > /sys/class/devfreq/soc:qcom,mincpubw/governor
        echo 10 > /sys/class/devfreq/soc:qcom,mincpubw/polling_interval

        # Control daemon for cxsd
        factory_mode=`getprop ro.recovery.assembly`
        if [ "$factory_mode" != "1" ]; then
            jig_mode=`cat /sys/class/switch/uart3/state`
            case "$jig_mode" in
                1)
                    echo "PM: JIG detected, do not stop at_distributor" > /dev/kmsg
                    ;;
                0)
                    echo "PM: stop at_distributor" > /dev/kmsg
                    stop at_distributor
                    stop sec_diag_uart_log
                    ;;
            esac
        fi

        # Cpuset parameters
        echo 0-1 > /dev/cpuset/background/cpus
        echo 0-3 > /dev/cpuset/system-background/cpus
        echo 0-3 > /dev/cpuset/restricted/cpus

        # Turn off boot scheduler boost
        echo 0 > /proc/sys/kernel/sched_boost

        # Disable CPU retention and enable sleep modes
        for cpu in cpu0 cpu1 cpu2 cpu3 cpu4 cpu5 cpu6 cpu7; do
            echo N > /sys/module/lpm_levels/L3/$cpu/ret/idle_enabled
        done
        echo N > /sys/module/lpm_levels/L3/l3-dyn-ret/idle_enabled
        echo 0 > /sys/module/lpm_levels/parameters/sleep_disabled

        # UFS powersaving and queue tuning
        echo 1 > /sys/devices/platform/soc/1d84000.ufshc/clkgate_enable
        echo 1 > /sys/devices/platform/soc/1d84000.ufshc/hibern8_on_idle_enable
        for queue in /sys/block/sd*/queue; do
            echo 0 > $queue/iosched/slice_idle
            echo 0 > $queue/iostats
            echo 0 > $queue/add_random
            echo 128 > $queue/read_ahead_kb
        done

        # VM tuning
        echo 0 > /sys/module/vmpressure/parameters/allocstall_threshold
        echo 1 > /proc/sys/vm/watermark_scale_factor

        setprop vendor.post_boot.parsed 1
        ;;
esac

if [ -f /sys/devices/soc0/select_image ]; then
    image_version="10:"
    image_version+=`getprop ro.build.id`
    image_version+=":"
    image_version+=`getprop ro.build.version.incremental`
    image_variant=`getprop ro.product.name`
    image_variant+="-"
    image_variant+=`getprop ro.build.type`
    oem_version=`getprop ro.build.version.codename`
    echo 10 > /sys/devices/soc0/select_image
    echo $image_version > /sys/devices/soc0/image_version
    echo $image_variant > /sys/devices/soc0/image_variant
    echo $oem_version > /sys/devices/soc0/image_crm_version
fi

console_config=`getprop persist.console.silent.config`
case "$console_config" in
    "1")
        echo 0 > /proc/sys/kernel/printk
        ;;
esac

misc_link=$(ls -l /dev/block/bootdevice/by-name/misc)
real_path=${misc_link##*>}
setprop persist.vendor.mmi.misc_dev_path $real_path

setprop vendor.powerhal.init 1
