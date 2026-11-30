package org.matrix.vector.manager.ui.screens.home

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.os.Build
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp

/**
 * 轻净 LSPosed 管理器 · 增强卡片。
 * 只依赖 manager / manager-ui 层，不触碰 daemon / zygisk / native / xposed。
 * 仿官方概览页补上设备 / 系统 / 架构信息，并提供一键复制诊断。
 */
@Composable
fun LightCleanExtrasCard(modifier: Modifier = Modifier) {
    val context = LocalContext.current
    val abi = if (Build.SUPPORTED_ABIS.isNotEmpty()) Build.SUPPORTED_ABIS[0] else "-"
    val diagnose = buildString {
        appendLine("应用：轻净 LSPosed 管理器")
        appendLine("包名：com.lyu323.lightclean.manager")
        appendLine("设备：${Build.MODEL} / ${Build.MANUFACTURER}")
        appendLine("系统：Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT})")
        appendLine("架构：$abi")
        appendLine("说明：独立定制版管理器，不与官方 org.lsposed.manager 冲突")
    }

    Card(modifier = modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 8.dp)) {
        Column(modifier = Modifier.padding(16.dp)) {
            Text("轻净增强", style = MaterialTheme.typography.titleMedium)
            Spacer(Modifier.height(8.dp))
            Text("设备：${Build.MODEL}", style = MaterialTheme.typography.bodyMedium)
            Text(
                "系统：Android ${Build.VERSION.RELEASE} · API ${Build.VERSION.SDK_INT}",
                style = MaterialTheme.typography.bodyMedium
            )
            Text("架构：$abi", style = MaterialTheme.typography.bodyMedium)
            Spacer(Modifier.height(6.dp))
            Text(
                "框架未激活？先到「主页 → 系统状态」看原因；只装 Manager 不含 Zygisk 框架本体。",
                style = MaterialTheme.typography.bodySmall
            )
            Spacer(Modifier.height(10.dp))
            Button(
                onClick = {
                    val cm =
                        context.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
                    cm?.setPrimaryClip(
                        ClipData.newPlainText("lightclean_diagnose", diagnose)
                    )
                }
            ) { Text("复制诊断信息") }
        }
    }
}
