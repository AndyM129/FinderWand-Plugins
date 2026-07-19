# 1、简介

基于 Finder 当前所在目录，提供「复制路径」与「用常用编辑器/终端打开」等快捷操作。在任意目录呼出 Finder 右键菜单，点击对应项即可。

# 2、功能

在右键菜单中生成一个「Current Path ...」入口，包含：

- 展示当前文件夹名（过长路径折叠为 `~/.../dirName`，置灰纯展示）。
- Copy Current Path：复制当前目录的完整路径到剪贴板。
- Copy Current Dir Name：仅复制当前文件夹名到剪贴板。
- Open In iTerm / VSCode / Comate / Sublime Text / Typora：用对应 App 打开当前目录。

# 3、使用方法

在 Finder 中进入目标目录，呼出右键菜单，展开「Current Path ...」，点击所需操作：

- 复制类操作会把结果写入系统剪贴板，可直接粘贴。
- 打开类操作会用对应 App 打开当前目录，需提前安装相应 App。

# 4、实现说明

FinderWand 的菜单参数解析会剥离引号且不经过 shell，因此本插件未把 `printf | pbcopy` 等命令内联进 `param`，而是参考 xbar 插件做法：

- 每个操作封装为独立函数（如 `copy_current_path`、`open_in_comate`）。
- 菜单项统一回调本脚本自身：`bash="$SELF" param0=--action param1=<函数名> param2="<当前目录>"`。
- 脚本以 `--action` 作哨兵参数进行分发，用 `declare -F` 自动识别函数名。新增操作只需定义同名函数并加一行 `menu_item`，无需维护分发列表。

`menu_item` 参数顺序：`title`、`action`、`disabled`、`terminal`、`sfimage`。

# 5、参数与依赖

- 复制功能依赖系统自带的 `/usr/bin/pbcopy`。
- 打开功能依赖系统自带的 `/usr/bin/open`，以及对应 App 已安装：iTerm、Visual Studio Code、Comate、Sublime Text、Typora。
- 若某个 App 未安装，点击对应项会打开失败，其余功能不受影响。可按需在 `main.sh` 中增删 `open_in_*` 函数与 `menu_item` 行。

# 6、作者

- 作者：AndyM129
- 主页：https://github.com/AndyM129
