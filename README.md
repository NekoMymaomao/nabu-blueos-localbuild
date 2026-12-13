# nabu-blueos-localbuild

> 小米平板 5 (nabu) 上，把 BlueOS 完整定制 UI 嵌进 uwuAOSP 底包的**局部编译**工程。

## 这不是什么

- **不是全量 AOSP 编译**。不 `repo sync`、不 `m bacon`、不产整套 ROM。
- 全编需要 64GB RAM / 400GB 磁盘，本工程不需要——只编译/重汇编**被 BlueOS 改动的少数几个类**，再重编配套的 oat/vdex。

## 这是什么

uwuAOSP（nabu 底包）与 BlueOS（vayu donor）同基于 Android 17 构建号 `CP2A.260605.016`。BlueOS 的定制 UI 改动集中在：
- `SystemUI.apk`（UI 主体 + 横屏适配）—— 已整包替换，不在此仓库编译。
- `Settings.apk`（BlueOS 设置页）—— 已验证可直接替换。
- `framework.jar` / `services.jar` 的少数类（SystemFonts、BlueOSVisualizerView、SoundEffectsHelper、Notifier）—— **本仓库用 GitHub Actions 原生 arm64 runner 局部重编**。

## 目录

| 目录 | 内容 |
|---|---|
| `patches/` | 官方 BlueOS patch 44 个（编号 0001–0044，patches/ 全量） |
| `landscape/` | 横屏适配工程 v2（BlueOSAronaFit 动态方案 + patch + 验收文档） |
| `smali-slices/` | 从 donor 抠出的目标改动类 smali（framework 6 + services 38） |
| `scripts/` | 局部编译脚本（dex 重汇编、dex2oat 重编 odex/boot image） |
| `.github/workflows/` | arm64 runner 上的局部编译 workflow |

## 关键：为什么用 arm64 runner

`dex2oat` 是 aarch64 二进制，在 x86 上只能靠 qemu 模拟，且依赖 bionic 动态链接环境（qemu 下静默失败）。GitHub Actions 提供**原生 ARM64 runner** `ubuntu-24.04-arm`，dex2oat 可直接原生运行——这是本工程能落地的决定性条件。

## 红线

- 私钥（`keys/`）、角色资源、签名产物、镜像本体**不进本仓库**。
- workflow 运行时的镜像输入通过 Release / LFS / secrets 提供，不 commit。
- 所有 GitHub 链接使用 `gh-proxy.org` 前置。

## 状态

见 [docs/STATUS.md](docs/STATUS.md)。未上机、未宣称完成。
