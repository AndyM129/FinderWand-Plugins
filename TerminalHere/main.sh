#!/bin/bash
# ---
# schema: 1
# id: TerminalHere
# title: 终端分屏
# description: Finder 工具栏按钮：打开终端并 cd 到当前 Finder 目录，与 Finder 窗口上下等分屏幕
# tags: [Develop, Productivity]
# version: 1.0.0
# author: AndyM129
# authorUrl: https://github.com/AndyM129
# minAppVersion: 1.6.0
# entries: [toolbar]
# toolbarIcon: sf:apple.terminal
# enabled: true
# ---
#
# 只有一个菜单项：点击工具栏按钮直接执行。
# terminal=true 跟随菜单栏「终端应用」设置；split=true（或 vertical）上下分屏，split=horizontal 左右分屏。

# 旧版宿主不认识 entries，会在右键菜单里运行本插件；只在工具栏触发时输出
[ "${FW_ENTRY}" = "toolbar" ] || exit 0

echo "在终端打开（上下分屏） | terminal=true split=vertical sfimage=apple.terminal"
