#!/bin/bash
# ---
# schema: 2
# id: CurrentPath
# title: 当前路径
# description: 提供基于当前路径的 复制路径、在 iTerm、VSCode、Comate、Sublime Text 中打开等操作
# iconUrl: icon.png
# previewUrl: preview.png
# tags: [Develop, Productivity, Utility]
# version: 2.0.0
# author: AndyM129
# authorUrl: https://github.com/AndyM129
# minAppVersion: 2.0.0
# enabled: true
# ---
#
# 使用说明见同目录 README.md；输出协议参考项目文档 DESIGN.md。
#
# 契约 v2：上下文由 FW_CONTEXT_FILE（结构化 JSON）承载，宿主不注入位置参数；
# 工作目录为 context.cwd；常用标量见 FW_* 便利视图（FW_TARGET_DIR / FW_FIRST_PATH / FW_ENTRY / FW_PLUGIN_DIR 等）。

############################# ↓↓↓ 操作封装（不参与菜单渲染，$1 为当前目录）↓↓↓ #############################
# FinderWand 菜单解析会剥离引号且不经过 shell，内联 `printf | pbcopy` 等命令会因转义/管道失效。
# 参考 xbar 插件做法：把每个操作封装为函数，菜单项以「本脚本 + 操作名」回调，避开一切转义问题。

# 复制完整路径到剪贴板
copy_current_path() { printf %s "$1" | /usr/bin/pbcopy; }

# 仅复制当前文件夹名
copy_current_dir_name() { printf %s "${1##*/}" | /usr/bin/pbcopy; }

# 在各编辑器/终端中打开当前目录
open_in_iterm() { /usr/bin/open -a iTerm "$1"; }
open_in_vscode() { /usr/bin/open -a "Visual Studio Code" "$1"; }
open_in_comate() { /usr/bin/open -a Comate "$1"; }
open_in_sublime() { /usr/bin/open -a "Sublime Text" "$1"; }
open_in_typora() { /usr/bin/open -a Typora "$1"; }

# 参数分发：被菜单项带 --action 回调时，若操作名是已定义函数则执行并退出。
# 新增操作只需定义同名函数，无需维护分发列表。渲染时宿主不注入位置参数，不会命中。
if [ "$1" = "--action" ]; then
  action="$2"
  shift 2
  if declare -F "${action}" >/dev/null 2>&1; then
    "${action}" "$@"
    exit 0
  fi
  echo "未知操作: ${action}" >&2
  exit 1
fi

############################# ↓↓↓ 无 --action 时正常渲染菜单 ↓↓↓ #############################

dir="$PWD"

# 本脚本绝对路径：菜单项回调时作为可执行文件
SELF="${FW_PLUGIN_DIR:+${FW_PLUGIN_DIR}/main.sh}"
[ -z "${SELF}" ] && SELF="$(cd "$(dirname "$0")" && pwd)/$(basename "$0")"

# 输出一个菜单项：
#   $1 title    显示标题（含 -- 层级前缀），如 "--Copy Current Path"
#   $2 action   点击执行的函数名，如 copy_current_path；为空则为纯展示/分组项
#   $3 disabled 是否置灰，true / false
#   $4 terminal 是否在终端运行，true / false
#   $5 sfimage  SF Symbol 图标名
# 可点击项统一回调本脚本：bash="$SELF" param0=--action param1=<action> param2="<dir>"
menu_item() {
  local title="$1" action="$2" disabled="$3" terminal="$4" sfimage="$5"
  local attrs=""
  [ -n "${sfimage}" ] && attrs="${attrs} sfimage=${sfimage}"
  if [ "${disabled}" = "true" ]; then
    attrs="${attrs} disabled=true"
  elif [ -n "${action}" ]; then
    attrs="${attrs} bash=\"${SELF}\" param0=--action param1=${action} param2=\"${dir}\""
    [ "${terminal}" = "true" ] && attrs="${attrs} terminal=true"
  fi
  if [ -n "${attrs}" ]; then
    echo "${title} |${attrs}"
  else
    echo "${title}"
  fi
}

# 精简展示：仅保留当前文件夹名，过长路径折叠为 ~/.../dirName
name="${dir##*/}"
[ -z "${name}" ] && name="/"
case "${dir}" in
  "${HOME}") disp="~" ;;
  "${HOME}"/*) disp="~/.../${name}" ;;
  *) disp=".../${name}" ;;
esac

# 一级：品牌入口
menu_item "Current Path ..." "" false false folder

# 当前路径（置灰纯展示）
menu_item "--${disp}" "" true false info.circle
echo "-----"

# 复制类
menu_item "--Copy Current Path" copy_current_path false false doc.on.clipboard
menu_item "--Copy Current Dir Name" copy_current_dir_name false false character.textbox
echo "-----"

# 在编辑器/终端中打开
menu_item "--Open In iTerm" open_in_iterm false false terminal
menu_item "--Open In VSCode" open_in_vscode false false chevron.left.forwardslash.chevron.right
menu_item "--Open In Comate" open_in_comate false false sparkles
menu_item "--Open In Sublime Text" open_in_sublime false false doc.plaintext
menu_item "--Open In Typora" open_in_typora false false doc.richtext
