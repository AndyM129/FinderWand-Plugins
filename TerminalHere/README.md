# 1、简介

`TerminalHere` 是 Finder 工具栏按钮示例插件：点击按钮，在终端中打开 Finder 当前目录，并与 Finder 窗口上下等分屏幕。适合用来演示 `entries: [toolbar]`、`toolbarIcon`、`terminal=` 与 `split=` 的组合用法。

要求 FinderWand **v1.6.0 及以上**（元信息中 `minAppVersion: 1.6.0`）。

# 2、功能

- 在 Finder 工具栏生成一个按钮，图标为 SF Symbol `apple.terminal`。
- 点击后按菜单栏「终端应用」的设置打开终端（系统「终端」或 iTerm），工作目录为 Finder 当前目录；终端窗口与 Finder 窗口上下等分（Finder 在上）。
- 终端内不显示 `cd`、`FW_*` 环境变量与命令行本身，只显示命令自身的输出。

# 3、使用方法

1. 在 FinderWand 菜单栏「安装插件」→「从插件市场安装」，输入 `TerminalHere`（也可直接复制本文件夹到 `~/.config/FinderWandPlugins/`）。
2. 菜单栏「Finder 工具栏」→ `TerminalHere` →「生成按钮…」，Finder 会选中位于 `~/Applications/FinderWand Toolbar/` 的按钮。
3. 按住 ⌘ 把按钮拖入 Finder 工具栏；移除时按住 ⌘ 拖出。

# 4、实现说明

`main.sh` 只输出一行菜单项，因此工具栏按钮点击即执行，不弹菜单：

```bash
echo "在终端打开（上下分屏） | terminal=true split=vertical sfimage=apple.terminal"
```

- `entries: [toolbar]`：仅注册为工具栏入口，不在右键菜单出现；`toolbarIcon: sf:apple.terminal` 指定按钮图标。
- `[ "$FW_ENTRY" = "toolbar" ] || exit 0`：旧版宿主不认识 `entries`，加此保护避免被右键菜单调用时产生误动作。
- `terminal=true` 跟随菜单栏「终端应用」；也可写 `terminal=iterm` / `terminal=terminal` 固定终端。
- `split=vertical`（等同 `split=true`）上下分屏，`split=horizontal` 左右分屏；需配合 `terminal=`。
- 单个菜单项时用 `sfimage=` 不影响点击行为，仅为图标参数写法示例。

调试：在插件目录执行 `FW_ENTRY=toolbar ./main.sh` 查看输出；执行记录见 `~/.config/FinderWand/logs/` 下的结构化 JSONL 日志。

# 5、作者

- 作者：AndyM129
- 主页：https://github.com/AndyM129
