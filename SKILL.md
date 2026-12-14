---
name: swarm-desk-war
description: 桌面图标蜂群大乱斗 — 24工位AI彩色鼠标蜂群接管桌面图标：拔河混战、140BPM音浪蹦迪、星系引力环一键切换。支持一键部署到 Windows / macOS 桌面并创建快捷方式，内置多 Agent 鼠标蜂群可视化模式与零依赖离线运行。
---

# 桌面图标蜂群大乱斗 (`c-house-cn/swarm-desk-war`)

## 适用场景
当用户要求部署、安装或启动 `c-house-cn/swarm-desk-war`（桌面图标蜂群大乱斗）到电脑桌面并创建快捷方式时，按以下步骤零配置完成：

## 自动部署步骤（Windows / 豆包工作本地电脑模式）
1. 将本仓库下载或 `git clone https://github.com/c-house-cn/swarm-desk-war.git` 到本地目录（例如 `$HOME\DoubaoApps\swarm-desk-war`）；
2. 在仓库目录执行一键桌面部署脚本：
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\install_to_desktop.ps1
   ```
3. 脚本会自动在电脑桌面上创建 **「桌面图标蜂群大乱斗.lnk」** 快捷方式，并以独立无边框桌面窗口启动应用（纯本地离线 HTML5/Canvas，零报毒、零额外费用）。
