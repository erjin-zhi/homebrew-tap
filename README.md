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
brew install --cask commit-bar   # 提交簿 CommitBar - 菜单栏 Git 提交统计与多仓库对比
brew install --cask lanmeow      # 懒喵 LANMeow - 局域网代理共享
brew install --cask tolan        # 投篮 ToLAN - 局域网文件双向共享
brew install --cask onelink      # 唤邻 OneLink - 碰边唤醒旁边的 Mac，用 Touch ID 解锁，用完一键锁定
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
| `commit-bar` | 提交簿 CommitBar | 在菜单栏查看多个 Git 仓库的提交墙、趋势和分支统计 | Apple Silicon | macOS 14+ | [commit-bar](https://github.com/erjin-zhi/commit-bar) |
| `lanmeow` | 懒喵 LANMeow | 把 Mac 上的代理分享给局域网里的手机和电脑 | Apple Silicon | macOS 27+ | [LANMeow](https://github.com/erjin-zhi/LANMeow) |
| `tolan` | 投篮 ToLAN | 把文件拖进 Mac 上的篮筐，同一局域网里的手机扫码就能收发 | Universal | macOS 26+ | [ToLAN](https://github.com/erjin-zhi/tolan) |
| `onelink` | 唤邻 OneLink | 碰边唤醒旁边的 Mac，分别授权后支持 Touch ID 解锁和一键锁定 | Apple Silicon | macOS 13+ | [OneLink](https://github.com/erjin-zhi/OneLink) |
| `remote-mate` | RemoteMate · 远程伴侣 | 一键防休眠、虚拟屏幕、网络检测，随时远程连接 Mac | Apple Silicon | macOS 14+ | [remote-mate](https://github.com/erjin-zhi/remote-mate) |
| `send-word` | 捎信 SendWord | 把 macOS 通知与 AI Agent 回复转发到企微/飞书/钉钉 | Apple Silicon | macOS 15+ | [send-word](https://github.com/erjin-zhi/send-word) |
| `silk` | Silk | macOS 原生 Markdown 查看与编辑器 | Apple Silicon | macOS 27+ | [silk](https://github.com/erjin-zhi/silk) |
| `windowpick` | 窗见 WindowPick | 同应用窗口缩略图预览与键盘快捷切换 | Apple Silicon | macOS 14+ | [windowpick](https://github.com/erjin-zhi/windowpick) |

### 投篮 ToLAN 更名升级

原 `lan-box` 配方已迁移为 `tolan`。通过 Homebrew 安装的用户请先完成传输，保存临时文件并退出旧版，再运行以下命令。

```bash
brew update
brew trust --cask erjin-zhi/tap/tolan # Homebrew 7+ 首次需要
brew upgrade --cask --greedy erjin-zhi/tap/tolan
```

如果已通过应用内更新升级，磁盘上的名称可能仍为 `LanBox.app`。可以继续使用。若要统一磁盘名称，请先确认没有单独安装的 `ToLAN.app`，再用 `brew reinstall --cask erjin-zhi/tap/tolan` 重装。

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

- `onelink` 使用个人 Apple Development 证书签名，未经 Apple 公证。安装时保留 macOS 的安全检查，系统可能阻止打开。两台 Mac 请安装相同版本。[立即锁定](https://github.com/erjin-zhi/OneLink#立即锁定)和[指纹解锁](https://github.com/erjin-zhi/OneLink#指纹解锁)在目标 Mac 上分别授权，已配对的设备无需重新配对。
- `commit-bar` 使用本地签名，尚未通过 Apple 公证。安装时保留 macOS 的安全检查，首次打开可能出现系统提示。
- `windowpick` 已通过 Apple 公证。`lanmeow`、`tolan`、`remote-mate`、`send-word` 和 `silk` 使用本地签名，安装脚本会移除 `com.apple.quarantine` 属性。
- 所有应用均内置 Sparkle 更新。GitHub Actions 每 6 小时检查一次已收录应用的最新 Release，自动同步版本号与 SHA-256，也支持手动触发。
