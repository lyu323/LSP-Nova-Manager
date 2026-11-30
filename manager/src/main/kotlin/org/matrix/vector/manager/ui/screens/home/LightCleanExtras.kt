package org.matrix.vector.manager.ui.screens.home

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp

/**
 * 轻净 LSPosed · 首页增强卡片（v3.0.0-custom）。
 * 对齐官方 LSPosed 概览页的信息密度：设备 / 系统 / API / 架构 / 包名，
 * 再加一键复制诊断、检查更新、清理旧版三个实用入口。
 * 只依赖 manager / manager-ui 层，不触碰 daemon / zygisk / native / xposed。
 */
@Composable
fun LightCleanExtrasCard(modifier: Modifier = Modifier) {
    val context = LocalContext.current
    val abi = if (Build.SUPPORTED_ABIS.isNotEmpty()) Build.SUPPORTED_ABIS[0] else "-"
    val diagnose = buildString {
        appendLine("应用：轻净 LSPosed（定制版管理器）")
        appendLine("包名：com.lyu323.lightclean.manager")
        appendLine("设备：${Build.MODEL} / ${Build.MANUFACTURER}")
        appendLine("系统：Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT})")
        appendLine("架构：$abi")
        appendLine("说明：独立包名 + 固定签名，覆盖更新，不会与官方 org.lsposed.manager 冲突")
        appendLine("提示：本应用是管理器，不含 Zygisk 框架本体；框架未运行请先看主页 -> 系统状态")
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
            Text("管理器包名：com.lyu323.lightclean.manager", style = MaterialTheme.typography.bodySmall)
            Spacer(Modifier.height(6.dp))
            Text(
                "框架未激活？到「主页 → 系统状态」看原因。只装 Manager 不含 Zygisk 框架本体，" +
                    "且不要和官方 LSPosed 混装、覆盖安装。",
                style = MaterialTheme.typography.bodySmall
            )
            Spacer(Modifier.height(10.dp))
            Button(
                modifier = Modifier.fillMaxWidth(),
                onClick = {
                    val cm =
                        context.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
                    cm?.setPrimaryClip(
                        ClipData.newPlainText("lightclean_diagnose", diagnose)
                    )
                }
            ) { Text("复制诊断信息") }
            Spacer(Modifier.height(6.dp))
            OutlinedButton(
                modifier = Modifier.fillMaxWidth(),
                onClick = {
                    val i = Intent(
                        Intent.ACTION_VIEW,
                        Uri.parse("https://github.com/lyu323/LSPosed-Vector-Custom/releases/latest")
                    )
                    i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                    try { context.startActivity(i) } catch (_: Exception) { }
                }
            ) { Text("检查 GitHub 更新（覆盖安装）") }
            Spacer(Modifier.height(6.dp))
            OutlinedButton(
                modifier = Modifier.fillMaxWidth(),
                onClick = {
                    // 清理旧包名残留，保证桌面只有一个图标
                    for (pkg in listOf("org.matrix.vector.manager", "org.matrix.vector.demo")) {
                        try {
                            val i = Intent(Intent.ACTION_DELETE, Uri.parse("package:$pkg"))
                            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                            context.startActivity(i)
                        } catch (_: Exception) { }
                    }
                }
            ) { Text("清理旧版残留（避免两个图标）") }
        }
    }
}
