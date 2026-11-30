package com.phonevita.app

import android.app.ActivityManager
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.hardware.Sensor
import android.hardware.SensorManager
import android.os.BatteryManager
import android.os.Build
import android.os.SystemClock
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

// local_auth (parmak izi testi) FragmentActivity gerektirir.
class MainActivity : FlutterFragmentActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "telefon_bakim/native")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getBatteryDetails" -> result.success(batteryDetails())
                    "getHardwareExtras" -> result.success(hardwareExtras())
                    // Dosya sistemi ve süreç çağrıları ana iş parçacığını bloklamasın.
                    "getRootChecks" -> Thread {
                        val checks = rootChecks()
                        runOnUiThread { result.success(checks) }
                    }.start()
                    else -> result.notImplemented()
                }
            }
    }

    // ---------------- Pil ----------------

    private fun batteryDetails(): Map<String, Any?> {
        val intent: Intent? = registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
        val manager = getSystemService(BATTERY_SERVICE) as BatteryManager

        val health = when (intent?.getIntExtra(BatteryManager.EXTRA_HEALTH, -1)) {
            BatteryManager.BATTERY_HEALTH_GOOD -> "good"
            BatteryManager.BATTERY_HEALTH_OVERHEAT -> "overheat"
            BatteryManager.BATTERY_HEALTH_DEAD -> "dead"
            BatteryManager.BATTERY_HEALTH_OVER_VOLTAGE -> "over_voltage"
            BatteryManager.BATTERY_HEALTH_COLD -> "cold"
            BatteryManager.BATTERY_HEALTH_UNSPECIFIED_FAILURE -> "failure"
            else -> "unknown"
        }
        val plugged = when (intent?.getIntExtra(BatteryManager.EXTRA_PLUGGED, 0)) {
            BatteryManager.BATTERY_PLUGGED_AC -> "ac"
            BatteryManager.BATTERY_PLUGGED_USB -> "usb"
            BatteryManager.BATTERY_PLUGGED_WIRELESS -> "wireless"
            else -> "none"
        }
        val tempTenths = intent?.getIntExtra(BatteryManager.EXTRA_TEMPERATURE, Int.MIN_VALUE)
        val voltageMv = intent?.getIntExtra(BatteryManager.EXTRA_VOLTAGE, -1)
        // Mikroamper; bazı cihazlar desteklemez (Int.MIN_VALUE veya 0 döner).
        val currentUa = manager.getIntProperty(BatteryManager.BATTERY_PROPERTY_CURRENT_NOW)

        return mapOf(
            "health" to health,
            "plugged" to plugged,
            "temperatureC" to if (tempTenths == null || tempTenths == Int.MIN_VALUE) null else tempTenths / 10.0,
            "voltageMv" to if (voltageMv == null || voltageMv <= 0) null else voltageMv,
            "technology" to intent?.getStringExtra(BatteryManager.EXTRA_TECHNOLOGY),
            "currentMa" to if (currentUa == Int.MIN_VALUE || currentUa == 0) null else currentUa / 1000,
        )
    }

    // ---------------- Donanım ----------------

    private fun hardwareExtras(): Map<String, Any?> {
        val am = getSystemService(ACTIVITY_SERVICE) as ActivityManager
        val sm = getSystemService(SENSOR_SERVICE) as SensorManager

        var maxKhz = 0L
        var minKhz = Long.MAX_VALUE
        File("/sys/devices/system/cpu/").listFiles { f -> f.name.matches(Regex("cpu\\d+")) }
            ?.forEach { cpu ->
                readLong(File(cpu, "cpufreq/cpuinfo_max_freq"))?.let { if (it > maxKhz) maxKhz = it }
                readLong(File(cpu, "cpufreq/cpuinfo_min_freq"))?.let { if (it < minKhz) minKhz = it }
            }

        val sensors = sm.getSensorList(Sensor.TYPE_ALL).map { s ->
            mapOf("name" to s.name, "vendor" to s.vendor, "type" to s.stringType)
        }

        val dm = resources.displayMetrics
        return mapOf(
            "socManufacturer" to if (Build.VERSION.SDK_INT >= 31) Build.SOC_MANUFACTURER else null,
            "socModel" to if (Build.VERSION.SDK_INT >= 31) Build.SOC_MODEL else null,
            "cpuMaxMhz" to if (maxKhz > 0) maxKhz / 1000 else null,
            "cpuMinMhz" to if (minKhz != Long.MAX_VALUE) minKhz / 1000 else null,
            "kernel" to System.getProperty("os.version"),
            "glEs" to am.deviceConfigurationInfo.glEsVersion,
            "uptimeMs" to SystemClock.elapsedRealtime(),
            "xdpi" to dm.xdpi.toDouble(),
            "ydpi" to dm.ydpi.toDouble(),
            "sensors" to sensors,
        )
    }

    private fun readLong(f: File): Long? = try {
        f.readText().trim().toLongOrNull()
    } catch (_: Exception) {
        null
    }

    // ---------------- Root ----------------

    private fun rootChecks(): List<Map<String, Any?>> {
        val checks = mutableListOf<Map<String, Any?>>()
        fun add(id: String, detected: Boolean, detail: String? = null) =
            checks.add(mapOf("id" to id, "detected" to detected, "detail" to detail))

        val suPaths = listOf(
            "/system/bin/su", "/system/xbin/su", "/sbin/su", "/su/bin/su", "/system/su",
            "/system/bin/.ext/su", "/system/usr/we-need-root/su", "/system/sd/xbin/su",
            "/system/bin/failsafe/su", "/data/local/su", "/data/local/bin/su",
            "/data/local/xbin/su", "/vendor/bin/su", "/product/bin/su", "/debug_ramdisk/su",
        )
        val foundSu = suPaths.filter { File(it).exists() }
        add("su_binary", foundSu.isNotEmpty(), foundSu.joinToString())

        val whichSu = runCommand("which", "su")
        add("which_su", !whichSu.isNullOrBlank(), whichSu)

        val managerPaths = listOf(
            "/sbin/.magisk", "/data/adb/magisk", "/data/adb/modules", "/cache/.disable_magisk",
            "/dev/.magisk.unblock", "/data/adb/ksu", "/data/adb/ksud", "/data/adb/ap",
        )
        val foundTraces = managerPaths.filter { File(it).exists() }
        add("root_traces", foundTraces.isNotEmpty(), foundTraces.joinToString())

        val pkgs = listOf(
            "com.topjohnwu.magisk", "io.github.huskydg.magisk", "io.github.vvb2060.magisk",
            "me.weishu.kernelsu", "me.bmax.apatch", "eu.chainfire.supersu",
            "com.noshufou.android.su", "com.koushikdutta.superuser", "com.kingroot.kinguser",
            "com.kingo.root",
        )
        val installed = pkgs.filter { isInstalled(it) }
        add("root_apps", installed.isNotEmpty(), installed.joinToString())

        val tags = Build.TAGS ?: ""
        add("test_keys", tags.contains("test-keys"), tags)

        val debuggable = getProp("ro.debuggable")
        val secure = getProp("ro.secure")
        add("unsafe_props", debuggable == "1" || secure == "0",
            "ro.debuggable=$debuggable, ro.secure=$secure")

        val rwSystem = try {
            File("/proc/mounts").readLines().any { line ->
                val p = line.split(" ")
                p.size > 3 && (p[1] == "/system" || p[1] == "/") && p[3].split(",").contains("rw")
            }
        } catch (_: Exception) {
            false
        }
        add("system_rw", rwSystem)

        val vbState = getProp("ro.boot.verifiedbootstate")
        val flashLocked = getProp("ro.boot.flash.locked")
        add("bootloader_unlocked", vbState == "orange" || flashLocked == "0",
            listOfNotNull(vbState?.let { "verifiedbootstate=$it" }, flashLocked?.let { "flash.locked=$it" })
                .joinToString())

        return checks
    }

    private fun isInstalled(pkg: String): Boolean = try {
        if (Build.VERSION.SDK_INT >= 33) {
            packageManager.getPackageInfo(pkg, PackageManager.PackageInfoFlags.of(0))
        } else {
            @Suppress("DEPRECATION")
            packageManager.getPackageInfo(pkg, 0)
        }
        true
    } catch (_: PackageManager.NameNotFoundException) {
        false
    }

    private fun getProp(name: String): String? =
        runCommand("getprop", name)?.takeIf { it.isNotBlank() }

    private fun runCommand(vararg cmd: String): String? = try {
        val p = ProcessBuilder(*cmd).redirectErrorStream(true).start()
        val out = p.inputStream.bufferedReader().readText().trim()
        p.waitFor()
        out
    } catch (_: Exception) {
        null
    }
}
