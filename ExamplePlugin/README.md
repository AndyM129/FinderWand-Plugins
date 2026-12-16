# 1、简介

Finder Wand 的示例插件，集中演示插件支持的全部菜单协议能力与用法，便于快速了解能做什么。若要开发自己的插件，建议从 `TemplatePlugin` 起步。

# 2、功能演示

本插件在 Finder 右键菜单中生成一个「Finder Wand 功能演示」入口，覆盖：

- 多级嵌套菜单（一级 / 二级 / 三级）。
- 分隔线。
- 图标（`sfimage`，随系统深浅色自动着色）。
- 动作类型：后台执行命令（`bash` + `paramN`）、在终端中运行（`terminal=true`）、打开链接（`href`）。
- 置灰不可点击项（`disabled=true`）。
- 条件显示：仅当有选中文件时才出现「对选中项操作」。
- 上下文：显示当前目录与插件目录。

# 3、输出协议（精简 xbar 子集）

`main.sh` 每次被呼出时，把要显示的菜单项按行输出到标准输出：

- 每个非空行是一个菜单项。
- 前导 `--` 对表示层级：无前缀为一级，`--` 为二级，`----` 为三级，依此类推。
- 纯 `-` 且长度不小于 3 的行是分隔线。
- 标题与参数用 ` | ` 分隔，参数为 `key=value`（value 可用双引号包裹）：
  - `bash=<可执行>` 配合 `param0..paramN=<参数>`：点击后台执行命令。
  - `terminal=true`：改为在「终端」中运行（可见输出）。
  - `href=<url>`：点击打开链接。
  - `disabled=true`：不可点击（置灰）。
  - `sfimage=<SF Symbol 名>`：菜单项图标。
- 脚本不输出任何行即不显示（可用于条件显示 / 隐藏）。

# 4、运行环境

脚本运行时可用：

- 位置参数：`$1` 为当前所在目录，`$2..$n` 为选中的文件路径。
- 契约 v2：结构化上下文在 `FW_CONTEXT_FILE` 指向的 JSON 文件里，宿主不注入位置参数；工作目录为 `context.cwd`。
- `FW_*` 便利视图：`FW_ENTRY` / `FW_PHASE` / `FW_MENU_KIND` / `FW_TARGET_PATH` / `FW_TARGET_DIR` / `FW_FIRST_PATH` / `FW_SELECTED_COUNT` / `FW_PLUGIN_DIR` / `FW_APP_VERSION` 等；多选一律读 JSON 的 `selected` 数组。

# 5、元信息字段

`main.sh` 头部 `# --- ... # ---` 注释块声明，供信息展示与安装校验：

- `schema`：元信息格式版本（当前为 1）。
- `id`：插件唯一标识，安装后即文件夹名。
- `title` / `description`：标题与简介。
- `iconUrl` / `previewUrl`：图标与预览图，支持网络图（`http(s)://`）或插件文件夹内相对图。
- `tags`：标签，如 `[Template]`。
- `version`：插件版本。
- `author` / `authorUrl`：作者与主页。
- `minAppVersion`：安装所需最低 App 版本。
- `enabled`：启用开关，仅显式为 `false` 时不加载。

# 6、依赖

无额外依赖，仅用到系统自带的 `/bin/echo`、`/bin/bash`、`/usr/bin/open`。

# 7、作者

- 作者：AndyM129
- 主页：https://github.com/AndyM129
