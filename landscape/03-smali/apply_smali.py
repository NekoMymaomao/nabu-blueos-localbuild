#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
把横屏适配补丁打进 apktool 反编译目录（幂等，可重复跑）

做两件事：
  1. 投放 smali_classes3/org/blueos/arona/BlueOSAronaFit.smali（新增类）
  2. 用 03-smali/AronaHost.layoutArona.smali 整段替换 AronaHost 里的 layoutArona()

为什么不用 patch：反编译出来的 smali 行号/寄存器分配可能和 donor 不一致，
按方法签名整段替换比按 hunk 偏移打更稳；已经打过的会直接跳过。

用法：
  python3 apply_smali.py --tree /path/to/apktool_out            # 打补丁
  python3 apply_smali.py --tree /path/to/apktool_out --check    # 只检查现状
  python3 apply_smali.py --tree /path/to/apktool_out --revert   # 还原 layoutArona（不删新类）
"""
import argparse
import glob
import os
import shutil
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
FIT_SRC = os.path.join(HERE, "BlueOSAronaFit.smali")
BODY_SRC = os.path.join(HERE, "AronaHost.layoutArona.smali")

HOST_REL = "smali/com/android/systemui/blueos/lockscreen/AronaHost.smali"
FIT_REL = "smali_classes3/org/blueos/arona/BlueOSAronaFit.smali"
SIG = ".method public final layoutArona(Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;)V"

# donor 原版方法体，用于 --revert。仅作兜底：正常还原请用自己反编译前的备份。
ORIG = '''.method public final layoutArona(Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;)V
    .locals 4

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    iget-object v0, v0, Lorg/blueos/arona/AronaView;->viewport:Lorg/blueos/arona/AronaView$Viewport;

    iget v1, p1, Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;->h:F

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    int-to-float v2, v1

    iget v3, v0, Lorg/blueos/arona/AronaView$Viewport;->w:F

    mul-float/2addr v2, v3

    iget v0, v0, Lorg/blueos/arona/AronaView$Viewport;->h:F

    div-float/2addr v2, v0

    float-to-int v0, v2

    iget-object v2, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget v1, p1, Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;->cx:F

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v1, v3

    int-to-float v0, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    sub-float/2addr v1, v0

    float-to-int v0, v1

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget p1, p1, Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;->top:F

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object p0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {p0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method'''


def read(p):
    with open(p, encoding="utf-8") as f:
        return f.read()


def replace_method(text, body):
    i = text.find(SIG)
    if i < 0:
        raise SystemExit("[错误] 找不到 layoutArona()，反编译目录不对或该 APK 版本不同")
    j = text.find(".end method", i)
    if j < 0:
        raise SystemExit("[错误] layoutArona() 结构异常（没有 .end method）")
    return text[:i] + body.rstrip("\n") + text[j + len(".end method"):]


def find_host(tree):
    """在 apktool 输出里定位 AronaHost.smali（可能在 smali/ 或 smali_classes2/）"""
    direct = os.path.join(tree, HOST_REL)
    if os.path.isfile(direct):
        return direct
    hits = glob.glob(os.path.join(
        tree, "smali*", "com", "android", "systemui", "blueos", "lockscreen", "AronaHost.smali"))
    return sorted(hits, key=len)[0] if hits else None


def fit_target(tree):
    """BlueOSAronaFit 必须和 org.blueos.arona 的类放同一个 dex，否则类加载器切不过去"""
    hits = glob.glob(os.path.join(tree, "smali*", "org", "blueos", "arona", "AronaView.smali"))
    if hits:
        return os.path.join(os.path.dirname(sorted(hits, key=len)[0]), "BlueOSAronaFit.smali")
    return os.path.join(tree, FIT_REL)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--tree", required=True, help="apktool 反编译输出目录")
    ap.add_argument("--check", action="store_true", help="只检查")
    ap.add_argument("--revert", action="store_true", help="还原 layoutArona")
    a = ap.parse_args()

    host = find_host(a.tree)
    if not host:
        print("[错误] 找不到 AronaHost.smali")
        print("      确认反编译目录结构是 apktool 的 smali/ smali_classesN/，且该 APK 的 dex 全部反编译了。")
        sys.exit(2)
    host_rel = os.path.relpath(host, a.tree)
    fit = fit_target(a.tree)
    fit_rel = os.path.relpath(fit, a.tree)

    text = read(host)
    patched = "BlueOSAronaFit" in text
    print(f"[状态] {host_rel}: {'已打补丁' if patched else '未打补丁'}")
    print(f"[状态] {fit_rel}: {'存在' if os.path.isfile(fit) else '缺失'}")
    if a.check:
        return

    if a.revert:
        if not patched:
            print("[跳过] 本来就是原版")
            return
        new = replace_method(text, ORIG)
        shutil.copy(host, host + ".bak-fit")
        open(host, "w", encoding="utf-8").write(new)
        print(f"[完成] 已还原 layoutArona（备份 {host_rel}.bak-fit）")
        print("[注意] BlueOSAronaFit.smali 保留未删：单独留着不会生效，删不删都行")
        return

    body = read(BODY_SRC)
    new = replace_method(text, body)
    if not patched:
        shutil.copy(host, host + ".bak-fit")
    open(host, "w", encoding="utf-8").write(new)
    os.makedirs(os.path.dirname(fit), exist_ok=True)
    shutil.copy(FIT_SRC, fit)
    print(f"[完成] 已替换 layoutArona（备份 {host_rel}.bak-fit）")
    print(f"[完成] 已投放 {fit_rel}")
    print("\n下一步：回编 APK → 重签 → 刷入 → 用 device_preview.py --compare 校准")
    print("      刷之前务必确认新类已在包里，否则 SystemUI 会 NoClassDefFoundError 起不来")


if __name__ == "__main__":
    main()
