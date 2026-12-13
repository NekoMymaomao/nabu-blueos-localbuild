# 状态（诚实登记，未宣称完成）

## 已完成（沙箱本地，可验证）
- [x] 两包下载校验（uwuAOSP 底包 / BlueOS donor），构建号同为 `CP2A.260605.016`
- [x] 44 个官方 patch 全量（编号 0001–0044）
- [x] 横屏适配 v2（`BlueOSAronaFit` 动态方案：平板居中 / 竖持 lobby×2/3 / 手机原值）
- [x] BlueOS SystemUI 整包替换（含横屏 patch），已写进 `system_ext_blueos.img`
- [x] 依赖扫描：donor 改动类引用外部类，底包缺失 0（PowerManagerService 因 LineageSettings 例外，改走方法级注入）
- [x] services_final.jar / framework_final.jar 已汇编（类数精确、改动落位、ZIP_STORED）
- [x] Settings.apk 可替换性验证（路径同构、同平台签名、无 BlueOS 自定义权限）
- [x] 确认 GitHub 原生 arm64 runner `ubuntu-24.04-arm` 可绕过 dex2oat qemu 死结

## 进行中 / 待验证
- [ ] 本仓库 workflow 首次实跑：在 arm64 runner 上跑通 dex2oat（关键关卡）
- [ ] boot-framework.art/oat 重编的完整 classpath 参数（framework 改动生效的充分条件）
- [ ] services.odex 重编后回填镜像
- [ ] Settings.apk 重签 + 写回 system_ext.img
- [ ] 全部分区封装成 nabu 可刷 ROM（可用 nabu-flash-builder 打包器）

## 红线
- 未上机；私钥/角色资源/签名产物/镜像本体不进本仓库。
- 本仓库是"局部编译源码就绪"，不等于"已产出可用 ROM"。
