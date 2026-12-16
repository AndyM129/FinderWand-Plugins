# 1、简介

FinderWand-Plugins 是 [Finder Wand](https://github.com/AndyM129/FinderWand) 的插件市场仓库。仓库根目录下每个文件夹是一个插件，文件夹名即插件 id，可在 Finder Wand 中按 id 一键安装。

# 2、如何安装

在 Finder Wand 菜单栏点开菜单，选择「安装插件」，有三种方式：

- 从插件市场安装：输入本仓库根目录下的插件 id（即文件夹名，如 `ExamplePlugin`）。
- 从指定插件仓库安装：输入任意 `owner/repo` 或完整 GitHub 地址，整仓作为一个插件安装（文件夹名为仓库名）。
- 从指定目录导入并安装：选择本地插件目录导入。

若目标插件已安装，可选择「备份后安装」（备份为 zip 后整体替换）或「覆盖安装」（同名覆盖、保留其它文件）。

# 3、现有插件

- `CurrentPath`：基于当前目录复制路径、用常用编辑器或终端打开。
- `ExamplePlugin`：示例插件，集中演示菜单协议的全部能力与用法（多级菜单、分隔线、图标、后台/终端执行、打开链接、条件显示等）。
- `TemplatePlugin`：模板插件，作为开发新插件的起点，复制后修改元信息与菜单逻辑即可。
- `TerminalHere`：工具栏按钮示例，打开终端并与 Finder 上下分屏（需 FinderWand v2.0.0+）。

# 4、插件结构

一个插件就是一个文件夹：

```
<插件 id>/
  main.sh        # 固定入口，元信息在头部（必需）
  README.md      # 使用说明（可选，给人读）
  icon.png       # 图标（可选）
  preview.png    # 预览图（可选）
```

- 文件夹名即插件 id，须为文件系统安全标识（建议小写字母、数字与 `-` `_`，不含空格与路径分隔符）。
- 必须包含入口脚本 `main.sh`。

# 5、元信息

在 `main.sh` 头部、紧跟 shebang，用 `# --- ... # ---` 注释块声明：

```bash
#!/bin/bash
# ---
# schema: 2
# id: my-plugin
# title: 我的插件
# description: 一句话简介
# iconUrl: icon.png
# previewUrl: preview.png
# tags: [demo]
# version: 1.0.0
# author: your-name
# authorUrl: https://github.com/your-name
# minAppVersion: 2.0.0
# enabled: true
# ---
```

- `schema`：**必填 `2`**，契约版本；未声明或为 `1` 的 v1 插件会被宿主明确拒绝并提示升级。
- `iconUrl` / `previewUrl` 支持网络图（`http(s)://`）或插件文件夹内相对图。
- `minAppVersion`：安装所需最低 Finder Wand 版本，过低会被拒绝安装。
- `enabled`：仅显式为 `false` 时不加载，缺省视为启用。

# 6、输出协议（精简 xbar 子集）

`main.sh` 每次被呼出时，把菜单项按行输出到标准输出：

- 每个非空行是一个菜单项；前导 `--` 对表示层级（无前缀一级、`--` 二级，依此类推）；纯 `-`（不少于 3 个）为分隔线。
- 标题与参数以 ` | ` 分隔，参数 `key=value`：`bash=` 配合 `paramN=`（后台执行）、`terminal=true`（终端运行）、`href=`（打开链接）、`disabled=true`（置灰）、`sfimage=`（SF Symbol 图标）。
- **运行环境（契约 v2）**：结构化上下文写在 `FW_CONTEXT_FILE` 指向的 JSON 文件里（`schema` / `phase` / `menuKind` / `target` / `selected` / `cwd` / `plugin` / `app` 等字段）。宿主不注入位置参数，位置参数留给插件自定义用途；工作目录已设为 `context.cwd`（`targetDir` → `windowDir` → home，绝不为空）。
- 常用标量由 `FW_*` 便利视图给出：`FW_ENTRY`、`FW_PHASE`、`FW_MENU_KIND`、`FW_TARGET_PATH`、`FW_TARGET_DIR`、`FW_FIRST_PATH`、`FW_SELECTED_COUNT`、`FW_REQUEST_ID`、`FW_PLUGIN_DIR`、`FW_APP_VERSION`、`FW_APPEARANCE` 等（缺失或可空时为空串）。**不提供有损的多路径环境变量**，多选一律读 JSON 的 `selected` 数组；`TemplatePlugin/main.sh` 的 `fw_selected_paths()` 演示了用 `jq -j` 输出 NUL 分隔的无损读法，无 jq 时回退 `python3`。
- 运行日志位于 `~/.config/FinderWand/logs/run-YYYY-MM-DD.001.jsonl`（每行一个 JSON 对象，1 MiB 分段、保留 7 天），可用 `jq -c` 逐行查看。

完整可运行示例见 `ExamplePlugin`。

# 7、贡献插件

1. Fork 本仓库。
2. 在根目录新增一个以插件 id 命名的文件夹，至少包含带元信息头的 `main.sh`，建议附 `README.md` 与 `icon.png` / `preview.png`。
3. 确保 `id` 与文件夹名一致且为安全标识，`main.sh` 可独立运行。
4. 提交 Pull Request。

# 8、许可证

见仓库根目录 `LICENSE`。
