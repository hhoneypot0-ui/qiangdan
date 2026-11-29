<div align="center">

![抢单助手](qiangdan.png)

# 抢单助手

校园互助 · 自动抢单工具（Android）

**订单一出现，帮你秒速抢下。** 手机停在互助页，后台自动刷新、认出蓝色按钮、点它。

[官网](https://hhoneypot0-ui.github.io/qiangdan) · [功能](#功能) · [快速上手](#快速上手) · [有问题？到 GitHub 提](https://github.com/hhoneypot0-ui/qiangdan/issues)

</div>

---

## 官网

响应式静态官网，放在本仓库 `docs/` 目录，用 GitHub Pages 部署：

- 仓库 **Settings → Pages → Source: Deploy from a branch → main branch /docs**
- 启用后地址为：`https://<你的账号>.github.io/qiangdan/`
- 手机（Android）和电脑（Windows）都能正常打开，自适应布局。

> 本仓库：`hhoneypot0-ui/qiangdan`；官网由 GitHub Pages 从 `main / docs` 部署。

## 功能

- 一直自动刷新，不漏单
- 截图识别蓝色「抢单」按钮并点击（不受小程序节点限制）
- 时间窗口、关键词过滤、接满自动停
- 免弹窗录屏授权（系统级授权一次配好）
- 抢到单提醒
- 默认蓝色主题，可切粉色
- 有问题直接跳转 GitHub 提 issue

## 目录结构

```
docs/           官网（GitHub Pages 静态站）
  index.html    主页（响应式）
  css/          样式
  assets/       SVG 矢量图（图标 / logo / favicon / hero）
smali-source/   基于原版 com.dsh.qiang 的 smali 源码（含本项目的全部改动）
apk/            打好的 APK
qiangdan.png    app 图标
```

## 快速上手（手机端）

1. 安装 `apk/qiangdan.apk`。
2. 打开 app，按界面顺序：
   - **开无障碍**：点按钮跳系统设置，把「抢单助手」打开。
   - **授权录屏**：点一下，截图识别自动开启。
   - **开始抢单**，然后切到微信互助小程序的刷单页放着。

用电脑配合（Windows）时，USB 连手机后：

```bash
adb install apk/qiangdan.apk
# 让录屏/通知授权免弹窗（按系统需要，部分机型 shell 无法写 secure 设置，需手动开）
adb shell appops set com.dsh.qiang PROJECT_MEDIA allow
adb shell appops set com.dsh.qiang POST_NOTIFICATION allow
adb shell settings put secure enabled_accessibility_services "com.dsh.qiang/.GrabService"
adb shell settings put secure accessibility_enabled 1
```

## 本地重编译（可选）

```bash
# 需要 apktool + JDK
java -jar apktool.jar b smali-source -o out.apk
zipalign -f -p 4 out.apk aligned.apk
apksigner sign --ks your.keystore --out signed.apk aligned.apk
```

## 有问题？

到 [GitHub Issues](https://github.com/hhoneypot0-ui/qiangdan/issues) 提一个，写清手机型号、安卓版本、现象和运行日志（`/sdcard/Download/qiang/grab_log.txt`）。

---

## 待办（交给能 push 的人）

- [ ] 建 GitHub 仓库 `qiangdan`（公开，才能用免费 Pages；第三方改版源码公开，注意合规风险）
- [ ] 把本目录 push 上去
- [ ] 开 GitHub Pages（main / docs）
- [x] 账号/仓库已定为 `hhoneypot0-ui/qiangdan`（官网里的 Issues 链接已指向它）

> 免责声明：本软件仅供学习交流，请勿用于违反平台或服务条款的用途；后果由使用者自行承担。
