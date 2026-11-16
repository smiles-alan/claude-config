用法：把整个文件夹拷到新电脑任意位置 → 双击 install.cmd
前提：新电脑已装 Claude Code（npm i -g @anthropic-ai/claude-code）
它会做 4 件事：复制配置+记忆、装 3 个插件、加 3 个 MCP。
老的 settings.json 会备份成 settings.json.bak。

注意：settings.json 明文含 DeepSeek API Key 和 GitHub Token，
只走自己的 U 盘/私有网盘/私有仓库，别传公开仓库或群文件。
