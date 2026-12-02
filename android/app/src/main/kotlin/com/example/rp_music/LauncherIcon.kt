package com.example.rp_music

import android.content.ComponentName
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

private val launcherAliases = mapOf(
    "original" to "LauncherOriginal",
    "christmas" to "LauncherChristmas",
    "monochrome" to "LauncherMonochrome",
)

fun registerLauncherIcon(context: Context, messenger: BinaryMessenger) {
    MethodChannel(messenger, "rp_music/app_icon").setMethodCallHandler { call, result ->
        if (call.method != "setAppIcon") {
            result.notImplemented()
            return@setMethodCallHandler
        }
        val selected = call.arguments as? String
        if (selected == null || selected !in launcherAliases) {
            result.error("invalid_icon", "Icono de aplicación desconocido.", null)
            return@setMethodCallHandler
        }
        try {
            updateLauncherIcon(context, selected)
            result.success(null)
        } catch (error: RuntimeException) {
            result.error("launcher_icon", error.message, null)
        }
    }
}

private fun updateLauncherIcon(context: Context, selected: String) {
    val manager = context.packageManager
    val flags = PackageManager.DONT_KILL_APP
    val activityPackage = MainActivity::class.java.name.substringBeforeLast('.')
    // On older Android versions enable the new entry before disabling the old one.
    val changes = launcherAliases.entries.sortedBy { it.key != selected }.mapNotNull { (id, alias) ->
        val component = ComponentName(context.packageName, "$activityPackage.$alias")
        val enabled = when (manager.getComponentEnabledSetting(component)) {
            PackageManager.COMPONENT_ENABLED_STATE_DEFAULT -> id == "christmas"
            PackageManager.COMPONENT_ENABLED_STATE_ENABLED -> true
            else -> false
        }
        val shouldEnable = id == selected
        if (enabled == shouldEnable) return@mapNotNull null
        val state = if (shouldEnable) PackageManager.COMPONENT_ENABLED_STATE_ENABLED
        else PackageManager.COMPONENT_ENABLED_STATE_DISABLED
        component to state
    }
    if (changes.isEmpty()) return
    if (Build.VERSION.SDK_INT >= 33) {
        manager.setComponentEnabledSettings(changes.map { (component, state) ->
            PackageManager.ComponentEnabledSetting(component, state, flags)
        })
    } else {
        changes.forEach { (component, state) ->
            manager.setComponentEnabledSetting(component, state, flags)
        }
    }
}
