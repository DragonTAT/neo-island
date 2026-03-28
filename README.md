# NeoIsland

A lightweight macOS menu bar app that adds a fake MacBook Pro notch to any Mac.

为你的 Mac 添加一个逼真的 MacBook Pro 风格刘海。

![macOS](https://img.shields.io/badge/macOS-13.0+-blue) ![Swift](https://img.shields.io/badge/Swift-5.9-orange) ![License](https://img.shields.io/badge/license-MIT-green)

## Features / 功能

- Pixel-perfect MacBook Pro notch replica / 高度还原 MacBook Pro 刘海外观
- Click-through — never blocks your interactions / 点击穿透，不影响任何操作
- Visible across all Spaces and desktops / 多桌面常驻显示
- Pure native Swift + AppKit, no Electron / 纯原生开发，零额外依赖
- Near-zero CPU and memory usage / 几乎零资源占用
- Menu bar icon to quit anytime / 状态栏图标，一键退出

## Screenshot / 截图

> TODO: Add screenshot here

## Install / 安装

### Download / 下载

从 [Releases](../../releases) 页面下载最新的 `NeoIsland.dmg`，打开后将 NeoIsland.app 拖入"应用程序"文件夹。

Download the latest `NeoIsland.dmg` from [Releases](../../releases), open it and drag NeoIsland.app to your Applications folder.

### Build from source / 从源码构建

```bash
git clone https://github.com/DragonTAT/neo-island.git
cd neoisland
swift build -c release
bash build.sh
open NeoIsland.app
```

Requires Xcode Command Line Tools and macOS 13.0+.

需要 Xcode 命令行工具和 macOS 13.0+。

## Usage / 使用

1. Open NeoIsland.app / 打开 NeoIsland.app
2. A notch appears at the top center of your screen / 屏幕顶部居中出现刘海
3. Click the menu bar icon to quit / 点击菜单栏图标退出

The app runs as a background accessory — no Dock icon, no window, just the notch.

应用以后台模式运行，没有 Dock 图标，没有窗口，只有刘海。

## How it works / 原理

NeoIsland creates a borderless, transparent, always-on-top `NSPanel` positioned at the top center of your main display. A custom `NSView` draws a black rounded rectangle with only the bottom corners rounded, mimicking the real MacBook Pro notch. The window is set to click-through (`ignoresMouseEvents`) and visible on all Spaces.

NeoIsland 创建了一个无边框、透明、始终置顶的 NSPanel 窗口，定位在主屏幕顶部居中。自定义 NSView 绘制一个仅底部圆角的黑色矩形，模拟真实的 MacBook Pro 刘海。窗口设置为鼠标穿透，在所有桌面空间可见。

## License / 许可

MIT
