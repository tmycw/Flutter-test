#!/usr/bin/env python3
"""用 Playwright 对 Flutter Web App 逐页截图（手机视口，2x 高清）。

依赖：pip install playwright && playwright install chromium
用法：python3 scripts/capture_screenshots.py
"""
import os
import sys
from playwright.sync_api import sync_playwright

BASE = "http://127.0.0.1:8899"
OUT = "/workspace/screenshots"

PAGES = [
    ("01_home", "?page=home&theme=light"),
    ("02_components", "?page=components&theme=light"),
    ("03_discover", "?page=discover&theme=light"),
    ("04_stock", "?page=stock&theme=light"),
    ("05_profile", "?page=profile&theme=light"),
    ("06_home_dark", "?page=home&theme=dark"),
]

# 手机视口 390x844，device_scale_factor=2 导出 780x1688 高清图
VIEWPORT = {"width": 390, "height": 844}
SCALE = 2


def main():
    os.makedirs(OUT, exist_ok=True)
    browser_ok = False
    with sync_playwright() as p:
        try:
            browser = p.chromium.launch(
                headless=True,
                args=[
                    "--no-sandbox",
                    "--disable-dev-shm-usage",
                    "--enable-unsafe-swiftshader",
                    "--use-angle=swiftshader",
                ],
            )
            browser_ok = True
        except Exception as e:
            print(f"启动 Chromium 失败: {e}", file=sys.stderr)
            # 尝试系统 chromium
            try:
                browser = p.chromium.launch(
                    headless=True,
                    executable_path="/usr/bin/chromium",
                    args=[
                        "--no-sandbox",
                        "--disable-dev-shm-usage",
                        "--enable-unsafe-swiftshader",
                        "--use-angle=swiftshader",
                    ],
                )
                browser_ok = True
            except Exception as e2:
                print(f"系统 Chromium 也失败: {e2}", file=sys.stderr)
                sys.exit(1)

        ctx = browser.new_context(
            viewport=VIEWPORT,
            device_scale_factor=SCALE,
            is_mobile=True,
            has_touch=True,
        )
        page = ctx.new_page()
        console_errors = []
        page.on("console", lambda m: console_errors.append(m.text) if m.type == "error" else None)

        for name, query in PAGES:
            url = f"{BASE}/{query}"
            print(f"打开 {url}")
            page.goto(url, wait_until="domcontentloaded")
            # Flutter 3.44 使用 CanvasKit/SkWasm 渲染器：
            # 内容绘制在 <canvas> 上，flt-glass-pane 仅作容器（不可见），
            # 因此等待 canvas 可见而非 flt-glass-pane。
            page.wait_for_selector("canvas", state="visible", timeout=30000)
            page.wait_for_timeout(3000)  # 给 canvas 绘制 & 动画稳定留时间
            path = os.path.join(OUT, f"{name}.png")
            page.screenshot(path=path, full_page=False)
            size = os.path.getsize(path)
            print(f"SCREENSHOT_SAVED: {path} ({size} bytes)")

        if console_errors:
            print("浏览器控制台错误（前 10 条）:")
            for e in console_errors[:10]:
                print("  -", e[:200])

        browser.close()


if __name__ == "__main__":
    main()
