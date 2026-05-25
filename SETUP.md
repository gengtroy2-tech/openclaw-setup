# OpenClaw + 飞书 安装与修复指南

## 前置条件

- Node.js >= 22.19
- Windows 10+

## 安装 OpenClaw

```bash
npm install -g openclaw@latest
```

## 配置

1. 复制配置模板：
```bash
copy openclaw.json.template openclaw.json
```

2. 编辑 `openclaw.json`，替换以下占位符：
- `YOUR_GATEWAY_TOKEN` — 自定义一个 token
- `YOUR_DEEPSEEK_API_KEY` — DeepSeek API Key
- `YOUR_FEISHU_APP_ID` — 飞书应用 App ID
- `YOUR_FEISHU_APP_SECRET` — 飞书应用 App Secret

## 启动 Gateway

```bash
openclaw gateway run
```

## 访问 Dashboard

```bash
openclaw dashboard --no-open
```

复制输出的 URL 到浏览器打开。

## 设备配对

如果浏览器提示设备需批准：
```bash
openclaw devices list          # 查看待审批设备
openclaw devices approve <id>  # 批准设备
```

## Gateway 无法启动（missing gateway.mode）

如果报错 `missing gateway.mode`，检查 `openclaw.json` 是否包含：
```json
"gateway": {
  "mode": "local",
  "auth": { "mode": "token", "token": "..." }
}
```

## 安装 Windows 定时任务（持久运行）

```bash
openclaw gateway install
```

这会创建一个计划任务，系统启动时自动运行 gateway。

## 更新

```bash
openclaw update
```

## 故障排查

```bash
openclaw status           # 快速状态检查
openclaw status --deep    # 深度诊断
openclaw gateway probe    # 测试 gateway 连接
```

## 飞书通道

- 飞书应用需要开启「长连接」接收事件（开发者后台 → 事件与回调 → 订阅方式 → 使用长连接接收事件）
- Bot 权限：获取用户信息、接收消息、发送消息
