# napcat-mjs-py

将第三方 **NapCat `.mjs` 插件**（单文件或含 `package.json` 的插件目录）一键转换为 **QQ 机器人「哈基米」** 可直接加载的 `plugins/*.py` 插件，通过 Node.js 兼容层在 `ws-guard` 网关层运行：

- **绕开新版 NapCat 官方插件白名单限制**：无需修改 NapCat 运行时本身
- **零 LLM Token 消耗**：斜杠指令直接在 `ws-guard` 网关层拦截响应
- **默认群聊需 `@机器人` 触发**：私聊可直接发指令，群聊支持在 `8765` Web 控制台单独调整开关

## 下载与使用

1. 前往 **[Releases](https://github.com/s7yyyy/napcat-mjs-py/releases)** 下载 `napcat-mjs-py-v1.0.0.zip`
2. 将压缩包内容**解压覆盖到 `QQ机器人-哈基米` 根目录**（包含 `转换mjs插件为py.bat`、`scripts/`、`plugins/`）
3. 把任意 NapCat `.mjs` 文件或插件文件夹**直接拖到 `转换mjs插件为py.bat` 图标上**（或双击后输入路径），脚本会自动生成 `plugins/<插件名>.py`
4. 运行一次 `4-重启ws-guard.bat`（或在 `8765` 控制台重启 `ws-guard`），并在 `http://127.0.0.1:8765/#plugins` 点击「重新扫描插件目录」即可启用

## 包含文件

- `转换mjs插件为py.bat`：Windows 一键拖拽/交互转换入口
- `scripts/convert_mjs_plugin.py`：解析 `package.json` / `.mjs` 元信息并生成 `plugins/*.py`
- `plugins/_napcat_mjs_shim.mjs`：Node.js NapCat 插件兼容层（提供 `plugin_init`、`plugin_onmessage`、`ctx.actions.call` 等接口）
- `plugins/_helpers.py`：共享的 `@机器人` 检测与纯文本提取辅助函数
- `README.md`：本说明文档
