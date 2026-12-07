# BlueOS 1.0 (Xiaomi 12 Pro / `zeus`) SukiSU-Nova + SUSFS 内核构建仓库

本仓库用于通过 **GitHub Actions** 云端编译与 **BlueOS 1.0 (`zeus`)** 完全同源、严格对齐 `vermagic`（`5.10.269-gki-geff4b40407a1`）的 **SukiSU-Nova + SUSFS** `AnyKernel3.zip` 内核包。

## 核心参数（已与手机实机对齐）
- **内核源码**：`LineageOS/android_kernel_xiaomi_sm8450` @ `eff4b40407a1b6f1b1ab84554cbb540bcb495175`
- **编译工具链**：AOSP Clang 22.0.2 (`clang-r596125`)
- **基准配置**：`config/blueos_zeus_stock.config`（直接从手机 `/proc/config.gz` 提取，保留 `CONFIG_MODVERSIONS=y`、`CONFIG_CFI_CLANG=y`、`CONFIG_LTO_CLANG_FULL=y`）
- **版本锁定**：`5.10.269-gki-geff4b40407a1`（自动校验，不带 `-dirty`，确保 390 个 `/vendor_dlkm` 驱动模块正常加载）

## 使用方法（3 步出包）

### 1. 推送到你的 GitHub 仓库
在 GitHub 新建一个空仓库（公开或私有均可，例如 `BlueOS-zeus-AnyKernel3`），然后在电脑 PowerShell 中执行：

```powershell
cd D:\Download\BlueOS-zeus-AnyKernel3
git init -b main
git add .
git commit -m "Initial BlueOS 1.0 zeus SukiSU-Nova + SUSFS build"
git remote add origin https://github.com/<你的GitHub用户名>/<你的仓库名>.git
git push -u origin main
```

### 2. 在 GitHub Actions 触发编译
1. 打开你的 GitHub 仓库 -> **Actions** 标签页；
2. 左侧点击 **Build BlueOS 1.0 (zeus) SukiSU-Nova + SUSFS AnyKernel3**；
3. 点击右侧 **Run workflow**（默认已勾选 `enable_susfs = true`）；
4. 等待编译完成（约 15~25 分钟），在页面底部 **Artifacts** 下载 `BlueOS-zeus-5.10.269-SukiSU-Nova-AnyKernel3`。

### 3. 刷入前安全建议
- 解压 Artifact 得到 `SukiSU-Nova-SUSFS-BlueOS-zeus-5.10.269-AnyKernel3.zip` 和原始 `Image`。
- **最稳妥的刷入方式**：在 SukiSU Nova 管理器中用 AnyKernel3 刷入（脚本会自动清理旧 LKM 的 `kernelsu.ko`），或者先刷回原版纯净 `D:\Download\KernelSU-zeus-switch\payload_boot\boot.img` 再刷该 `AnyKernel3.zip`。
- 如需无风险测试，也可将解压出的 `Image` 打包进原版 `boot.img` 生成临时 `test_boot.img`，进 Fastboot 执行 `fastboot boot test_boot.img` 验证开机后再正式刷入。
- 保留电脑上的原版 `D:\Download\KernelSU-zeus-switch\payload_boot\boot.img`，万一遇到异常随时进 Fastboot 执行 `fastboot flash boot_a boot.img` 即可 5 秒恢复。
