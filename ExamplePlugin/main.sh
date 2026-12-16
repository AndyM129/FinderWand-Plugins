#!/bin/bash
# ---
# schema: 2
# id: ExamplePlugin
# title: 示例插件（功能演示）
# description: 演示 Finder Wand 插件支持的全部菜单协议能力与用法
# iconUrl: icon.png
# previewUrl: preview.png
# tags: [Example]
# version: 2.0.0
# author: AndyM129
# authorUrl: https://github.com/AndyM129
# minAppVersion: 2.0.0
# enabled: true
# ---
#
# 这是 Finder Wand 的示例插件，覆盖当前支持的全部菜单协议能力。
# 使用说明与协议详解见同目录 README.md；若要开发新插件，建议从 TemplatePlugin 起步。
#
# 契约 v2：上下文由 FW_CONTEXT_FILE（结构化 JSON）承载，宿主不注入位置参数；
# 工作目录为 context.cwd；常用标量见 FW_* 便利视图：
#   FW_ENTRY / FW_MENU_KIND / FW_TARGET_PATH / FW_TARGET_DIR / FW_FIRST_PATH / FW_SELECTED_COUNT
#   FW_PLUGIN_DIR / FW_APP_VERSION / FW_APPEARANCE / FW_REQUEST_ID
# 多选一律读 FW_CONTEXT_FILE 的 selected 数组。

# ===== 一级：品牌入口（带图标），其下挂各类演示 =====
echo "Finder Wand 功能演示 | sfimage=wand.and.stars"

# --- 动作类型 ---
echo "--动作类型 | sfimage=bolt.fill"
echo "----打开项目主页（href） | href=https://github.com/AndyM129/FinderWand sfimage=safari"
echo "----后台执行 echo（bash，结果写结构化日志） | sfimage=play.fill bash=/bin/echo param0=hello param1=finderwand"
echo "----在终端运行（terminal=true，可见输出） | terminal=true sfimage=terminal bash=/bin/bash param0=-c param1=\"echo 当前目录: \$PWD; echo ---; ls -la; echo; echo 按任意键关闭; read -n1\""

# --- 图标演示（sfimage 随深浅色自动着色）---
echo "--图标演示 | sfimage=photo.on.rectangle"
echo "----星标 | disabled=true sfimage=star.fill"
echo "----文件夹 | disabled=true sfimage=folder"
echo "----齿轮 | disabled=true sfimage=gearshape"

# --- 多级嵌套与分隔线 ---
echo "--多级嵌套 | sfimage=list.bullet.indent"
echo "----第二级（含子项）"
echo "------第三级（可点，后台 echo） | bash=/bin/echo param0=level-3"
echo "----分隔线下方"
echo "-----"
echo "----分隔线之后的项 | disabled=true"

# ===== 一级分隔线 =====
echo "---"

# ===== 一级：上下文信息（置灰纯展示） =====
echo "当前目录: ${PWD} | disabled=true sfimage=folder"
echo "插件目录: ${FW_PLUGIN_DIR} | disabled=true sfimage=shippingbox"

# ===== 条件显示：仅当有选中项时出现 =====
if [ "${FW_SELECTED_COUNT:-0}" -gt 0 ]; then
  count="${FW_SELECTED_COUNT}"
  first="${FW_FIRST_PATH}"

  echo "已选 ${count} 项 | disabled=true sfimage=checkmark.circle"
  echo "对选中项操作 | sfimage=doc.on.doc"
  echo "--用默认程序打开第一个 | sfimage=arrow.up.forward.app bash=/usr/bin/open param0=\"${first}\""
  echo "--在访达中显示第一个 | sfimage=magnifyingglass bash=/usr/bin/open param0=-R param1=\"${first}\""
fi

# ===== 错误可视化演示（默认关闭）=====
# 取消下面这行注释：脚本以非 0 退出，菜单会追加一条不可点击的
# 「⚠️ ExamplePlugin（执行失败，退出码 N）」提示项。
# exit 3
