# erjin-zhi/homebrew-tap

Official [Homebrew](https://brew.sh) tap for macOS apps by [@erjin-zhi](https://github.com/erjin-zhi).

[@erjin-zhi](https://github.com/erjin-zhi) 个人 macOS 软件的 Homebrew 仓库，支持一键安装、升级与彻底卸载。

## 快速开始 / Quick Start

先添加仓库（只需执行一次；如使用 Homebrew 7+，再执行一次 `brew trust` 信任该 Tap）：

```bash
brew tap erjin-zhi/tap
brew trust erjin-zhi/tap # Homebrew 7+ 需要首次信任第三方 Tap
```

然后按需安装任意应用：

```bash
brew install --cask lanmeow      # 懒喵 LANMeow - 局域网代理共享
brew install --cask lan-box      # LanBox - 局域网文件双向共享
brew install --cask remote-mate  # 远程伴侣 RemoteMate - 防休眠/虚拟屏/网络检测
brew install --cask send-word    # 捎信 SendWord - macOS 通知与 AI 回复转发
brew install --cask silk         # Silk - 原生 Markdown 查看与编辑器
brew install --cask windowpick   # 窗见 WindowPick - 同应用窗口缩略图切换
```

也可以不提前 `tap`，直接一行命令安装：

```bash
brew install --cask erjin-zhi/tap/silk
```

## 收录软件 / Available Casks

| Cask | 应用名称 | 简介 | 架构 | 最低系统要求 | 仓库 |
| --- | --- | --- | --- | --- | --- |
| `lanmeow` | 懒喵 LANMeow | 把 Mac 上的代理分享给局域网里的手机和电脑 | Apple Silicon | macOS 27+ | [LANMeow](https://github.com/erjin-zhi/LANMeow) |
| `lan-box` | LanBox | 局域网文件共享工具，拖放粘贴、扫码浏览器双向传输 | Universal | macOS 26+ | [lan-box](https://github.com/erjin-zhi/lan-box) |
| `remote-mate` | RemoteMate · 远程伴侣 | 一键防休眠、虚拟屏幕、网络检测，随时远程连接 Mac | Apple Silicon | macOS 14+ | [remote-mate](https://github.com/erjin-zhi/remote-mate) |
| `send-word` | 捎信 SendWord | 把 macOS 通知与 AI Agent 回复转发到企微/飞书/钉钉 | Apple Silicon | macOS 15+ | [send-word](https://github.com/erjin-zhi/send-word) |
| `silk` | Silk | macOS 原生 Markdown 查看与编辑器 | Apple Silicon | macOS 27+ | [silk](https://github.com/erjin-zhi/silk) |
| `windowpick` | 窗见 WindowPick | 同应用窗口缩略图预览与键盘快捷切换 | Apple Silicon | macOS 14+ | [windowpick](https://github.com/erjin-zhi/windowpick) |

## 常用维护命令 / Maintenance

```bash
# 更新仓库并升级已安装的应用
brew update && brew upgrade --cask

# 卸载应用
brew uninstall --cask <cask>

# 卸载应用并清理配置文件和缓存
brew uninstall --cask --zap <cask>
```

## 关于签名与自动更新 / Notes

- **首次打开说明**：除 `windowpick` 已通过 Apple 公证外，其余应用当前采用本地 / ad-hoc 签名。对应 Cask 已在 `postflight_steps` 阶段自动移除 `com.apple.quarantine` 属性，安装后可直接打开使用。
- **版本同步**：所有应用均内置 Sparkle 应用内更新；本仓库同时配置了 GitHub Actions（每 6 小时自动检查一次，也支持手动触发），自动同步各仓库最新 Release 的版本号与 SHA-256。
