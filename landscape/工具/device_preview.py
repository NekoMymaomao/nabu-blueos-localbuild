#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
真机横屏布局验证 / 校准工具 v2（在真机所在机器上运行）

作用：把真机上 AronaView 的真实 bounds dump 出来，与 smali 公式算出的预测
矩形并排对比，并可直接把预测框叠到截图上，每刷一版快速校准。

相对 v1 的修正：
  1. 设备/方向判定统一到 profile，自动套用与补丁一致的 fit 规则
     （auto / off / center / center-scale），不再手工传 --lobby-scale。
  2. 修 screen_info() 在 run() 返回 None 时的 AttributeError。
  3. 新增 --json 报告、--overlay 叠框图、--compare 预测 vs 实际自动比对。
  4. 新增 --settings 输出可直接粘贴的 adb settings 命令。
  5. 预测与实际不一致时给出排查顺序（按历史故障分布排序）。

用法：
  python3 device_preview.py --preset tablet-land              # 只算，不连设备
  python3 device_preview.py --preset tablet-land --compare    # 连设备：dump+截图+比对
  python3 device_preview.py --width 2560 --height 1600 --swdp 800
  python3 device_preview.py --preset phone                    # 回归：应与原竖屏一致

坐标公式（实测自 donor SystemUI 0.9.0 smali，非编造）：
  AronaHost.layoutArona(Place p):
      h    = int(p.h * scale * hostH)
      w    = int(h * vp.w / vp.h)          vp = FULL_BODY(1011,2128) / UPPER_BODY(660,1187)
      left = int(cx * hostW - w/2)         cx = 平板 ? 0.5 : p.cx
      top  = int(p.top * hostH)
  Place: clock(0.8574, 0.0625, 0.19583) fingerprint(0.80185, 0.61458, 0.29167)
         lobby(0.5, 0.26667, 1.125)
  halo 触摸区: (0.416667W, 0.071667H)-(0.601852W, 0.111667H)，-24dp 外扩
"""
import argparse
import json
import os
import re
import subprocess
import sys
import xml.etree.ElementTree as ET
from datetime import datetime

# ---- smali 实证常量（与 03-smali/BlueOSAronaFit.smali 的判定保持一致）----
VP = {"FULL_BODY": (1011.0, 2128.0), "UPPER_BODY": (660.0, 1187.0)}
PLACES = {
    "clock": (0.857407, 0.062500, 0.195833),
    "fingerprint": (0.801852, 0.614583, 0.291667),
    "lobby": (0.500000, 0.266667, 1.125000),
}
HALO_FRACTION = (0.416667, 0.071667, 0.601852, 0.111667)
LOBBY_SCALE = 2.0 / 3.0
TABLET_SWDP = 600

PRESETS = {
    "phone": dict(w=1080, h=2400, swdp=420, vp="FULL_BODY", fit="auto"),
    "tablet-land": dict(w=2560, h=1600, swdp=800, vp="FULL_BODY", fit="auto"),
    "tablet-port": dict(w=1600, h=2560, swdp=800, vp="FULL_BODY", fit="auto"),
    "tablet-land-upper": dict(w=2560, h=1600, swdp=800, vp="UPPER_BODY", fit="auto"),
}


def fit_rule(w, h, swdp, fit):
    """与 BlueOSAronaFit.smali 完全同构：返回 (center, lobby_scale, 说明)"""
    tablet = swdp >= TABLET_SWDP
    if fit == "off":
        return False, 1.0, "fit=1 关闭（强制原竖屏值）"
    if fit == "center":
        return True, 1.0, "fit=2 只居中"
    if fit == "center-scale":
        return True, LOBBY_SCALE, "fit=3 居中+lobby 2/3"
    # auto
    portrait = w <= h
    if tablet and portrait:
        return True, LOBBY_SCALE, "fit=0 自动：平板竖持 → 居中 + lobby 2/3"
    if tablet:
        return True, 1.0, "fit=0 自动：平板横屏 → 居中"
    return False, 1.0, "fit=0 自动：手机 → 原值不动"


def predict(W, H, vp_key="FULL_BODY", center=False, lobby_scale=1.0):
    """按 smali 公式算四个区域的矩形 (left, top, right, bottom)，int 截断与 dalvik 一致"""
    vp_w, vp_h = VP[vp_key]
    out = {}
    for name, (cx, top, hf) in PLACES.items():
        hf_eff = hf * lobby_scale if name == "lobby" else hf
        cx_eff = 0.5 if center else cx
        hh = int(hf_eff * H)
        ww = int(hh * vp_w / vp_h)
        left = int(cx_eff * W - ww / 2.0)
        out[name] = (left, int(top * H), left + ww, int(top * H) + hh)
    a, b, c, d = HALO_FRACTION
    out["halo_touch"] = (int(a * W), int(b * H), int(c * W), int(d * H))
    return out


def overflow_notes(pred, W, H):
    out = []
    for name, (l, t, r, b) in pred.items():
        if name == "halo_touch":
            continue
        if b > H:
            out.append(f"{name} 底部越界 {b - H}px（占屏高 {b / H:.0%}）")
        if t < 0:
            out.append(f"{name} 顶部越界 {-t}px")
        if l < 0:
            out.append(f"{name} 左侧越界 {-l}px")
        if r > W:
            out.append(f"{name} 右侧越界 {r - W}px")
    return out


# ---------------- adb ----------------
def run(cmd, capture=True):
    try:
        return subprocess.run(cmd, capture_output=capture, text=True, timeout=60)
    except FileNotFoundError:
        print("[错误] 找不到 adb。请安装 platform-tools 并加入 PATH。")
        sys.exit(1)
    except subprocess.TimeoutExpired:
        print(f"[错误] 命令超时: {' '.join(cmd)}")
        return None


def adb_devices():
    r = run(["adb", "devices"])
    if r is None:
        return []
    return [ln.split("\t")[0] for ln in r.stdout.splitlines() if "\tdevice" in ln]


def sh(*args):
    """adb shell，失败返回空串而不是抛异常"""
    r = run(["adb", "shell"] + list(args))
    return (r.stdout or "").strip() if r else ""


def screen_info():
    return sh("wm", "size"), sh("wm", "density")


def rotation_deg():
    """尽力取当前旋转（0/90/180/270），取不到返回 None"""
    raw = sh("dumpsys", "input")
    m = re.search(r"SurfaceOrientation:\s*(\d)", raw)
    if m:
        return {0: 0, 1: 90, 2: 180, 3: 270}.get(int(m.group(1)))
    raw = sh("dumpsys", "display")
    m = re.search(r"rotation=(\d)", raw)
    if m:
        return int(m.group(1)) * 90
    return None


def swdp():
    m = re.search(r"sw(\d+)dp", sh("wm", "density") + sh("dumpsys", "window", "displays"))
    if m:
        return int(m.group(1))
    # 退化：按最小边 / density 估
    return None


def dump_hierarchy():
    run(["adb", "shell", "uiautomator", "dump", "/sdcard/window_dump.xml"], capture=False)
    r = run(["adb", "shell", "cat", "/sdcard/window_dump.xml"])
    if r and "<hierarchy" in (r.stdout or ""):
        return r.stdout
    return None


def parse_bounds(s):
    m = re.match(r"\[(\d+),(\d+)\]\[(\d+),(\d+)\]", s or "")
    return tuple(int(x) for x in m.groups()) if m else None


def parse_nodes(xml_str):
    nodes = []
    try:
        root = ET.fromstring(xml_str)
    except Exception:
        return nodes
    for n in root.iter("node"):
        rect = parse_bounds(n.get("bounds"))
        if not rect:
            continue
        nodes.append(dict(
            cls=n.get("class", ""), rid=n.get("resource-id", ""),
            text=(n.get("text", "") or "")[:40],
            desc=(n.get("content-desc", "") or "")[:40], rect=rect,
        ))
    return nodes


# ---------------- 比对 / 叠图 ----------------
ARONA_KEYS = ("org.blueos.arona.AronaView",)

def pick_arona(nodes):
    for n in nodes:
        if n["cls"] in ARONA_KEYS:
            return n
    for n in nodes:
        blob = f"{n['cls']} {n['rid']} {n['desc']}"
        if "arona" in blob.lower():
            return n
    return None


def compare(pred, nodes, tol=6):
    """预测 vs 真机；返回 (ok, rows, verdict)"""
    hit = pick_arona(nodes)
    rows = []
    if not hit:
        return None, rows, "未在层级里找到 AronaView（锁屏 uiautomator 常失败，见排查清单）"
    # 真机上三组站位互斥，只有当前一组存在；用最接近的一组做匹配
    best, best_d = None, 1 << 30
    for name in ("clock", "fingerprint", "lobby"):
        d = sum(abs(a - b) for a, b in zip(pred[name], hit["rect"]))
        if d < best_d:
            best, best_d = name, d
    pl, pt, pr, pb = pred[best]
    al, at, ar, ab = hit["rect"]
    d = dict(group=best, dx=(al + ar) // 2 - (pl + pr) // 2, dy=(at + ab) // 2 - (pt + pb) // 2,
             dw=(ar - al) - (pr - pl), dh=(ab - at) - (pb - pt))
    rows.append(d)
    ok = all(abs(v) <= tol for k, v in d.items() if k != "group")
    verdict = (f"命中 {best}：中心偏移 ({d['dx']:+d},{d['dy']:+d}) px，"
               f"尺寸差 ({d['dw']:+d},{d['dh']:+d}) px → " + ("PASS" if ok else "FAIL"))
    return ok, rows, verdict


def overlay(png_path, pred, out_path):
    try:
        from PIL import Image, ImageDraw
    except ImportError:
        print("[提示] 未装 Pillow，跳过叠图：pip install pillow")
        return None
    try:
        img = Image.open(png_path).convert("RGBA")
    except Exception as e:
        print(f"[提示] 打不开截图（{e}），跳过叠图")
        return None
    layer = Image.new("RGBA", img.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    colors = {"clock": (88, 166, 255, 200), "fingerprint": (188, 140, 255, 200),
              "lobby": (240, 136, 62, 190), "halo_touch": (63, 185, 80, 220)}
    sx, sy = img.size[0] / max(1, plan_w), img.size[1] / max(1, plan_h)
    for k, (l, t, r, b) in pred.items():
        box = [l * sx, t * sy, r * sx, b * sy]
        d.rectangle(box, outline=colors[k], width=max(2, int(img.size[0] / 400)))
        d.text((box[0] + 6, box[1] + 4), k, fill=colors[k])
    out = Image.alpha_composite(img, layer)
    out.convert("RGB").save(out_path)
    return out_path


plan_w = plan_h = 0  # overlay 用，main 里赋值


def main():
    global plan_w, plan_h
    ap = argparse.ArgumentParser(description="真机横屏布局验证 / 校准（v2）")
    ap.add_argument("--preset", choices=PRESETS, help="设备预设；不给则读真机")
    ap.add_argument("--width", type=int, default=0, help="覆盖屏宽（px）")
    ap.add_argument("--height", type=int, default=0, help="覆盖屏高（px）")
    ap.add_argument("--swdp", type=int, default=0, help="smallestScreenWidthDp，平板一般 ≥600")
    ap.add_argument("--vp", default="", choices=list(VP) + [""], help="角色视口，默认 FULL_BODY")
    ap.add_argument("--fit", default="", choices=["auto", "off", "center", "center-scale", ""],
                    help="适配档位；默认跟随补丁的 blueos_arona_fit")
    ap.add_argument("--compare", action="store_true", help="连设备：dump + 截图 + 自动比对")
    ap.add_argument("--only-dump", action="store_true", help="只 dump，不截图")
    ap.add_argument("--out", default="./device_dump", help="输出目录")
    ap.add_argument("--json", default="", help="报告写到指定 json 文件")
    ap.add_argument("--settings", action="store_true", help="只打印 settings 命令")
    ap.add_argument("--dry-run", action="store_true", help="不连设备，纯公式")
    args = ap.parse_args()
    if args.only_dump:
        args.compare = True          # only-dump 只在连设备流程里有意义

    # ---- 解析设备参数 ----
    p = dict(PRESETS[args.preset]) if args.preset else {}
    W = args.width or p.get("w", 0)
    H = args.height or p.get("h", 0)
    SD = args.swdp or p.get("swdp", 0)
    vp_key = args.vp or p.get("vp", "FULL_BODY")
    fit = args.fit or p.get("fit", "auto")
    conn = None

    if not (W and H) and not args.dry_run:
        devs = adb_devices()
        if not devs:
            print("[错误] adb devices 没有设备。确认 USB 调试已开、线已连、授权已点；")
            print("       或加 --preset tablet-land 只算坐标。")
            sys.exit(1)
        conn = devs[0]
        print(f"[设备] {conn}")
        size_line, dens_line = screen_info()
        print(f"[分辨率] {size_line or '(读不到)'}   [密度] {dens_line or '(读不到)'}")
        m = re.search(r"(\d+)x(\d+)", size_line)
        if m:
            W, H = int(m.group(1)), int(m.group(2))
        rot = rotation_deg()
        print(f"[旋转] {rot if rot is not None else '(读不到)'}°")
        if SD == 0:
            SD = swdp() or 0
            if SD:
                print(f"[swdp] {SD}")
    if not (W and H):
        print("[错误] 读不到分辨率，请用 --preset 或 --width/--height 指定。")
        sys.exit(1)
    if SD == 0:
        SD = 800 if min(W, H) >= 1200 else 420
        print(f"[swdp] 未取到，按 {SD} 估算（平板阈值 {TABLET_SWDP}）")

    center, lobby_scale, why = fit_rule(W, H, SD, fit)
    plan_w, plan_h = W, H
    pred = predict(W, H, vp_key, center, lobby_scale)

    print("=" * 66)
    print(f" host {W}x{H}  swdp={SD}  vp={vp_key} ({VP[vp_key][0]:.0f}/{VP[vp_key][1]:.0f})")
    print(f" 规则 {why}  →  center={center}  lobby_scale={lobby_scale:.4f}")
    print("=" * 66)
    print("--- smali 公式预测矩形 (l,t)-(r,b) ---")
    for name, (l, t, r, b) in pred.items():
        print(f"  {name:12s}: ({l:5d},{t:5d})-({r:5d},{b:5d})  {r - l}x{b - t}")
    for note in overflow_notes(pred, W, H):
        print(f"  ! {note}")

    if args.settings:
        print("\n--- 可直接执行的校准命令 ---")
        print(f'  adb shell settings put secure blueos_arona_fit { {"auto":0,"off":1,"center":2,"center-scale":3}[fit] }')
        l, t, r, b = pred["lobby"]
        print('  # 自定义站位（mode=4 时生效，格式 cx;top;h，均为屏占比）：')
        print('  adb shell settings put secure blueos_arona_mode 4')
        print(f'  adb shell settings put secure blueos_arona_custom '
              f'{(l + r) / 2 / W:.6f};{t / H:.6f};{(b - t) / H:.6f}')
        return

    if args.dry_run or not args.compare:
        if args.json:
            write_json(args.json, dict(W=W, H=H, swdp=SD, vp=vp_key, fit=fit, center=center,
                                       lobby_scale=lobby_scale, predict=pred,
                                       overflow=overflow_notes(pred, W, H)))
            print(f"\n[报告] {args.json}")
        if not args.compare:
            print("\n（加 --compare 连设备做预测 vs 实际比对）")
        return

    # ---- 连设备 ----
    os.makedirs(args.out, exist_ok=True)
    ts = datetime.now().strftime("%Y%m%d_%H%M%S")
    print("\n--- uiautomator dump ---")
    xml = dump_hierarchy()
    nodes, report = [], {}
    if xml:
        path = os.path.join(args.out, f"hierarchy_{ts}.xml")
        open(path, "w", encoding="utf-8").write(xml)
        nodes = parse_nodes(xml)
        print(f"  {len(nodes)} 个节点 → {path}")
        ok, rows, verdict = compare(pred, nodes)
        print(f"  {verdict}")
        report.update(compare=dict(ok=ok, rows=rows, verdict=verdict))
    else:
        print("  [提示] dump 失败。锁屏常失败，属正常；解锁到桌面重跑或靠截图人工核对。")

    png = None
    if not args.only_dump:
        png = os.path.join(args.out, f"screen_{ts}.png")
        try:
            with open(png, "wb") as f:
                ret = subprocess.run(["adb", "exec-out", "screencap", "-p"],
                                     stdout=f, stderr=subprocess.PIPE, timeout=60)
            if ret.returncode == 0 and os.path.getsize(png) > 1000:
                print(f"  截图 {png} ({os.path.getsize(png)} bytes)")
            else:
                print("  [提示] 截图异常，手动试: adb exec-out screencap -p > screen.png")
                png = None
        except Exception as e:
            print(f"  [提示] 截图失败：{e}")
            png = None

    if png:
        ov = os.path.join(args.out, f"overlay_{ts}.png")
        if overlay(png, pred, ov):
            print(f"  叠图 {ov}（预测框画在真机截图上，直接看对不对）")
            report["overlay"] = ov

    print("\n" + "=" * 66)
    print(" 不一致时的排查顺序（按历史命中率）")
    print("  1) blueos_arona_fit 是否与预期档位一致（0 自动 / 1 关 / 2 居中 / 3 居中+2/3）")
    print("  2) vp 选错：FULL_BODY 还是 UPPER_BODY（决定 w，宽度差 ≈ 15%）")
    print("  3) 改的是哪一层：AronaHost（锁屏宿主）还是 BlueOSCharacterSection 里的 Place 默认值")
    print("  4) 换过打包：APK 里是否真的带 BlueOSAronaFit 类（dexdump | grep BlueOSAronaFit）")
    print("  5) host 宽度取到的是全屏还是父容器（getWidth()==0 会直接 return，表现为不刷新）")
    print("=" * 66)

    if args.json:
        report.update(W=W, H=H, swdp=SD, vp=vp_key, fit=fit, center=center,
                      lobby_scale=lobby_scale, predict=pred)
        write_json(args.json, report)
        print(f"\n[报告] {args.json}")


def write_json(path, obj):
    os.makedirs(os.path.dirname(os.path.abspath(path)), exist_ok=True)
    with open(path, "w", encoding="utf-8") as f:
        json.dump(obj, f, ensure_ascii=False, indent=2)


if __name__ == "__main__":
    main()
