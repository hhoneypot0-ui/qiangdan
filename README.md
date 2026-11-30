<div align="center">

<img src="assets/icon.svg" alt="抢单助手" width="96" height="96">

# 抢单助手

**校园互助 · 自动抢单工具（Android）**

把手机停在互助小程序页面，它在后台自动刷新、认出蓝色「抢单」按钮、秒速下单。你不用盯、也不用比手快。

[![官网](https://img.shields.io/badge/官网-点击进入-2F6BF7?style=flat-square)](https://hhoneypot0-ui.github.io/qiangdan/)
[![平台](https://img.shields.io/badge/平台-Android_11%2B%20·%20Windows-4C8DFF?style=flat-square)](https://hhoneypot0-ui.github.io/qiangdan/#platforms)
[![开源](https://img.shields.io/badge/License-MIT-blue?style=flat-square)](LICENSE)
[![状态](https://img.shields.io/badge/学习工具-仅供参考-16A34A?style=flat-square)](https://hhoneypot0-ui.github.io/qiangdan/#faq)

**[→ 官网](https://hhoneypot0-ui.github.io/qiangdan/)** · [下载 APK（GitHub Release）](https://github.com/hhoneypot0-ui/qiangdan/releases) · [功能](#功能) · [快速上手](#快速上手) · [配置](#配置项) · [有问题？提 Issue](https://github.com/hhoneypot0-ui/qiangdan/issues)

</div>

---

## 它能做什么

- 持续**自动刷新**互助列表，新单不漏。
- 小程序不让直接点按钮，它就**截图看颜色**，专认那个蓝色「抢单」按钮并点击。
- **关键词 / 屏蔽词**过滤：只接你要的，带屏蔽词的单自动跳过。
- **时间窗口**：只在开单那几分钟跑，平时不空转。
- **接满自动停**，到手**提醒**一声。
- 录屏授权**配好一次、长期不弹框**。

> 它是"帮你盯页面"，不是"比谁手快"——把刷新和点击交给它，你只管放着。

## 目录结构

```
docs/            官网（GitHub Pages 静态站，响应式，手机/电脑自适应）
  index.html     主页
  css/           样式
  assets/        SVG 矢量图：icon / logo / favicon / hero
smali-source/    本项目 smali 源码（apktool 反编译 + 全部改动）
apk/             打好的 APK（qiangdan.apk）
assets/          图标与矢量图（SVG，仓库/官网共用）
```

## 快速上手（手机端）

1. 安装 `apk/qiangdan.apk`。
2. 打开 app，按界面顺序：
   - **开无障碍** → 跳系统设置把「抢单助手」打开；
   - **授权录屏** → 同意一次（截图识别会自动保持开启）；
   - **开始抢单**，然后切到微信校园互助小程序的刷单页放着。

> 部分机型（如 ColorOS）重启后系统会重置无障碍，需要重开一次；关键词/屏蔽词等配置一般保留。

## 用电脑配合（Windows）

USB 连手机后，可用 adb 远程装、配、看日志：

```bash
adb install apk/qiangdan.apk
# 让录屏/通知授权免弹窗（按系统需要；部分机型 shell 无法写 secure 设置，需手动开）
adb shell appops set com.dsh.qiang PROJECT_MEDIA allow
adb shell appops set com.dsh.qiang POST_NOTIFICATION allow
# 无障碍（同上，部分机型需手动）
adb shell settings put secure enabled_accessibility_services "com.dsh.qiang/.GrabService"
adb shell settings put secure accessibility_enabled 1
```

运行日志：`/sdcard/Download/qiang/grab_log.txt`。

## 配置项

app 的关键词/屏蔽词等**存在配置文件**里（界面无单独输入框），键如下：

| 键 | 含义 | 示例 |
|---|---|---|
| `kw` | 抢单关键词（逗号分隔） | `抢单,接单,立即抢` |
| `exclude_item` | 屏蔽物品 | `桶装水,大件,快递柜` |
| `exclude_loc` | 屏蔽地点 | `送上楼,送到宿舍` |
| `exclude_other` | 屏蔽其他 | `查寝,代寝,讲座` |
| `limit` | 一次最多接几单 | `5` |
| `refresh_ms` | 刷新间隔（毫秒） | `1500` |

文件位置：`shared_prefs/qiang.xml`（debug 版可用 `adb run-as com.dsh.qiang` 读写）。

## 本地重编译（可选）

```bash
java -jar apktool.jar b smali-source -o out.apk
zipalign -f -p 4 out.apk aligned.apk
apksigner sign --ks your.keystore --out signed.apk aligned.apk
```

## 官网

放在 `docs/`，用 GitHub Pages 部署：
**Settings → Pages → Deploy from a branch → main branch /docs**，启用后地址：
`https://hhoneypot0-ui.github.io/qiangdan/`

## 反馈

到 [GitHub Issues](https://github.com/hhoneypot0-ui/qiangdan/issues) 提一个，写清**机型、安卓版本、现象、运行日志**。

---

## 免责声明

本软件仅供**学习交流**，请勿用于违反平台或服务条款的用途。使用请确认不违反你所在学校的规定；由此产生的一切后果由使用者自行承担，开发者不承诺对任何直接或间接损失负责。
