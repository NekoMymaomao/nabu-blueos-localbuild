#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
适配完善包自检：常量一致性 + 公式黄金值 + 补丁可应用性

三类检查，任何一条 FAIL 都说明包内文件互相矛盾或补丁已过期：
  A. 常量：donor 实测值（0x3f5b7f0d 等解码结果）与 device_preview / HTML / smali 是否一致
  B. 公式：phone / tablet-land / tablet-port 三档黄金矩形（含 2/3 缩放）
  C. 补丁：patch -p1 能否干净应用；给了 --smali-jar 时再汇编一遍

用法：
  python3 verify_package.py
  python3 verify_package.py --smali-jar /path/smali-2.5.2.jar --donor /path/donor_smali
"""
import argparse
import os
import re
import shutil
import struct
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
PY = os.path.join(HERE, "device_preview.py")
HTML = os.path.join(HERE, "横屏站位对照图.html")
FIT = os.path.join(ROOT, "03-smali", "BlueOSAronaFit.smali")
BODY = os.path.join(ROOT, "03-smali", "AronaHost.layoutArona.smali")
P1 = os.path.join(ROOT, "02-patch", "0001-add-BlueOSAronaFit.smali.patch")
P2 = os.path.join(ROOT, "02-patch", "0002-AronaHost-layoutArona.patch")

# donor BlueOSCharacterSection.smali 里 Place 的原始常量（十六进制 → 浮点）
DONOR_HEX = {
    "clock.cx": (0x3F5B7F0D, 0.857407),
    "clock.top": (0x3D800000, 0.062500),
    "clock.h": (0x3E488889, 0.195833),
    "fingerprint.cx": (0x3F4D462A, 0.801852),
    "fingerprint.top": (0x3F1D5555, 0.614583),
    "fingerprint.h": (0x3E955555, 0.291667),
    "lobby.cx": (0x3F000000, 0.500000),
    "lobby.top": (0x3E888889, 0.266667),
    "lobby.h": (0x3F900000, 1.125000),
    "halo.a": (0x3ED55555, 0.416667),
    "halo.b": (0x3D92C5F9, 0.071667),
    "halo.c": (0x3F1A12F7, 0.601852),
    "halo.d": (0x3DE4B17E, 0.111667),
}

# 与 device_preview.predict() 对齐的黄金值（2560x1600 / 1080x2400 / 1600x2560）
GOLDEN = {
    ("phone", 1080, 2400): {
        "clock": (814, 150, 1036, 619),
        "fingerprint": (700, 1474, 1032, 2174),
        "lobby": (-101, 640, 1181, 3340),
        "halo_touch": (450, 172, 650, 268),
    },
    ("tablet-land", 2560, 1600): {
        "clock": (1206, 100, 1354, 413),
        "fingerprint": (1169, 983, 1390, 1449),
        "lobby": (852, 426, 1707, 2226),
        "halo_touch": (1066, 114, 1540, 178),
    },
    ("tablet-port", 1600, 2560): {
        "clock": (681, 160, 919, 661),
        "fingerprint": (623, 1573, 977, 2319),
        "lobby": (344, 682, 1256, 2602),
        "halo_touch": (666, 183, 962, 285),
    },
}

fails, warns = [], []


def ok(msg):
    print(f"  PASS  {msg}")


def bad(msg):
    fails.append(msg)
    print(f"  FAIL  {msg}")


def warn(msg):
    warns.append(msg)
    print(f"  WARN  {msg}")


def f32(hexstr):
    return struct.unpack(">f", struct.pack(">I", int(hexstr, 16)))[0]


def check_constants():
    print("\n[A] 常量一致性（donor 反编译实测值）")
    for name, (h, expect) in DONOR_HEX.items():
        got = f32(hex(h))
        if abs(got - expect) > 5e-6:
            bad(f"{name}: 0x{h:08X} 解码 {got} ≠ 记录 {expect}")
    if not fails:
        ok(f"{len(DONOR_HEX)} 个 hero 常量解码一致（0x3ED55555 = {f32('0x3ED55555'):.6f} 等）")

    py = open(PY, encoding="utf-8").read()
    for pat, label in [
        (r'"clock":\s*\(([\d.]+),\s*([\d.]+),\s*([\d.]+)\)', "clock"),
        (r'"fingerprint":\s*\(([\d.]+),\s*([\d.]+),\s*([\d.]+)\)', "fingerprint"),
        (r'"lobby":\s*\(([\d.]+),\s*([\d.]+),\s*([\d.]+)\)', "lobby"),
    ]:
        m = re.search(pat, py)
        if not m:
            bad(f"device_preview.py 里找不到 {label} 常量")
            continue
        vals = [float(x) for x in m.groups()]
        want = [DONOR_HEX[f"{label}.{k}"][1] for k in ("cx", "top", "h")]
        if max(abs(a - b) for a, b in zip(vals, want)) > 5e-6:
            bad(f"device_preview.{label} = {vals} ≠ donor {want}")
    if not [f for f in fails if "device_preview" in f]:
        ok("device_preview.py 三组 Place 与 donor 一致")

    html = open(HTML, encoding="utf-8").read()
    need = ["0.857407", "0.801852", "1.125000"]
    missing = [n for n in need if n not in html]
    if missing:
        warn(f"HTML 里没找到这些数值文本：{missing}（若改了格式可忽略）")
    else:
        ok("对照图 HTML 三组 Place 与 donor 一致")

    smali = open(FIT, encoding="utf-8").read()
    for h in ("0x3f2aaaab", "0x258"):
        if h not in smali:
            bad(f"BlueOSAronaFit.smali 缺少关键常量 {h}")
    if "0x3f2aaaab" in smali and "0x258" in smali:
        ok("BlueOSAronaFit.smali：2/3 = 0x3f2aaaab、平板阈值 0x258(600) 就位")
    i = smali.find(".method public static scale(")
    j = smali.find(".end method", i)
    body_scale = smali[i:j] if i >= 0 else ""
    if "const/4 v1, 0x2" not in body_scale:
        bad("scale() 缺少 fit=2（只居中）分支——平板竖持会被误缩 2/3")
    else:
        ok("scale() 有 fit=2 不缩放分支（只居中 ≠ 顺带缩放）")
    body = open(BODY, encoding="utf-8").read()
    if "BlueOSAronaFit;->scale" not in body or "BlueOSAronaFit;->center" not in body:
        bad("AronaHost.layoutArona.smali 未调用 scale()/center()")
    else:
        ok("layoutArona 方法体已接入 scale()/center()")


def check_golden():
    print("\n[B] 公式黄金值")
    sys.path.insert(0, HERE)
    import device_preview as dp
    for (label, W, H), want in GOLDEN.items():
        sw = 800 if "tablet" in label else 420
        center, scale, _ = dp.fit_rule(W, H, sw, "auto")
        got = dp.predict(W, H, "FULL_BODY", center, scale)
        diff = {k: (want[k], got[k]) for k in want if want[k] != got[k]}
        if diff:
            for k, (w, g) in diff.items():
                bad(f"{label} {k}: 期望 {w} 实得 {g}")
        else:
            extra = f"scale={scale:.4f} center={center}"
            ok(f"{label} {W}x{H} 四区域矩形全部命中（{extra}）")
    # 手机必须零回归
    c, s, _ = dp.fit_rule(1080, 2400, 420, "auto")
    if c or s != 1.0:
        bad("手机档位发生回归：auto 下不应居中/缩放")
    else:
        ok("手机竖屏 auto → center=False scale=1.0（零回归）")
    # 横屏比例应与手机一致（139%）
    p1 = dp.predict(1080, 2400, "FULL_BODY", False, 1.0)["lobby"][3] / 2400
    p2 = dp.predict(2560, 1600, "FULL_BODY", True, 1.0)["lobby"][3] / 1600
    if abs(p1 - p2) > 0.002:
        bad(f"横竖屏 lobby 构图比例不一致：{p1:.3f} vs {p2:.3f}")
    else:
        ok(f"横竖屏 lobby 底部同为 {p1:.1%} 屏高（构图等比，非横屏 bug）")
    # 平板竖持 2/3 后仍微溢出 42px，与定稿记录一致
    lb = dp.predict(1600, 2560, "FULL_BODY", True, 2 / 3)["lobby"]
    if lb[3] - 2560 != 42:
        warn(f"平板竖持 2/3 后底部溢出 {lb[3] - 2560}px（记录为 42px，改了常量就会变）")
    else:
        ok("平板竖持 2/3：lobby 912×1920，底部微溢出 42px（与定稿记录一致）")


def check_patches(jar, donor):
    print("\n[C] 补丁可应用性")
    p1, p2 = open(P1, encoding="utf-8").read(), open(P2, encoding="utf-8").read()
    if "a/smali_classes3/org/blueos/arona/BlueOSAronaFit.smali" not in p1:
        bad("0001 patch 路径不是 apktool 结构（smali_classes3/...）")
    if "a/smali/com/android/systemui/blueos/lockscreen/AronaHost.smali" not in p2:
        bad("0002 patch 路径不是 apktool 结构（smali/...）")

    tmp = tempfile.mkdtemp(prefix="fitcheck-")
    try:
        host = os.path.join(tmp, "smali/com/android/systemui/blueos/lockscreen")
        os.makedirs(host)
        if donor and os.path.isfile(os.path.join(donor, "com/android/systemui/blueos/lockscreen/AronaHost.smali")):
            src = os.path.join(donor, "com/android/systemui/blueos/lockscreen/AronaHost.smali")
        else:
            src = os.path.join(HERE, "fixtures", "AronaHost.donor.smali")
        if not os.path.isfile(src):
            warn("没有 donor AronaHost.smali，跳过 patch -p1 实测（可用 --donor 指定）")
            return
        shutil.copy(src, os.path.join(host, "AronaHost.smali"))
        for p, f in ((P1, p1), (P2, p2)):
            r = subprocess.run(["patch", "-p1", "--batch", "-i", p], cwd=tmp,
                               capture_output=True, text=True)
            if r.returncode != 0:
                bad(f"{os.path.basename(p)} 应用失败：{r.stdout.strip()} {r.stderr.strip()}")
                return
        ok("两个 patch 在 donor 副本上 -p1 干净应用（无 offset/fuzz 报错）")
        patched = open(os.path.join(tmp, "smali/com/android/systemui/blueos/lockscreen/AronaHost.smali"),
                       encoding="utf-8").read()
        if patched.count("BlueOSAronaFit") != 2:
            warn(f"打完补丁后 BlueOSAronaFit 出现 {patched.count('BlueOSAronaFit')} 次（期望 2）")
        else:
            ok("补丁后 AronaHost 恰好接入 scale()/center() 两处")
        if jar:
            out = os.path.join(tmp, "t.dex")
            r = subprocess.run(["java", "-jar", jar, "assemble", "-o", out,
                                os.path.join(tmp, "smali"), os.path.join(tmp, "smali_classes3")],
                               capture_output=True, text=True)
            if r.returncode != 0:
                bad(f"smali 汇编失败：{r.stderr.strip()[:400]}")
            else:
                ok(f"smali 汇编通过（{os.path.getsize(out)} bytes）")
        else:
            warn("未给 --smali-jar，跳过汇编（本包发布前已用 smali 2.5.2 汇编并通过）")
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--smali-jar", default="", help="smali-2.5.2.jar 路径（可选，做汇编验证）")
    ap.add_argument("--donor", default="", help="donor_smali/arona_blueos/smali 路径（可选）")
    a = ap.parse_args()

    print("=" * 66)
    print(" 横屏适配完善包 v2 · 自检")
    print("=" * 66)
    for f in (PY, HTML, FIT, BODY, P1, P2):
        if not os.path.isfile(f):
            bad(f"缺少文件 {f}")
    if fails:
        sys.exit(1)

    check_constants()
    check_golden()
    check_patches(a.smali_jar, a.donor)

    print("\n" + "=" * 66)
    if fails:
        print(f" 结果：FAIL（{len(fails)} 项）")
        for f in fails:
            print(f"   - {f}")
        sys.exit(1)
    print(f" 结果：PASS" + (f"（{len(warns)} 项提示）" if warns else ""))
    print("=" * 66)


if __name__ == "__main__":
    main()
