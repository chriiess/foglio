<p align="center">
  <img src="assets/icon-1024.png" width="160" alt="Foglio 图标">
</p>

<h1 align="center">Foglio</h1>

<p align="center">
  免费、轻量、原生的 macOS 电子表格，直接打开你的 Excel 文件。<br>
  下载 7.7 MB · 0.24 秒启动 · 无需账号、无订阅。
</p>

<p align="center">
  <img alt="macOS 14+" src="https://img.shields.io/badge/macOS-14%2B-1f9d6b">
  <img alt="Apple silicon 与 Intel" src="https://img.shields.io/badge/Apple%20silicon%20%2B%20Intel-universal-1f9d6b">
  <a href="#许可"><img alt="License: MIT or Apache-2.0" src="https://img.shields.io/badge/license-MIT%20%2F%20Apache--2.0-1f9d6b"></a>
  <img alt="界面语言：中文" src="https://img.shields.io/badge/%E7%95%8C%E9%9D%A2-简体中文-1f9d6b">
</p>

<p align="center">
  <a href="https://github.com/GetFoglio/foglio/releases/latest"><b>下载官方 Foglio 1.0.3</b></a> ·
  <a href="https://getfoglio.app">getfoglio.app</a> ·
  <a href="https://github.com/GetFoglio/foglio">上游仓库</a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/screenshots/zh-grid.png">
    <img src="docs/screenshots/zh-grid.png" width="860" alt="Foglio 在 macOS 上的中文界面：含公式与柱形图的销售表">
  </picture>
</p>

> **本仓库是什么？**
> 这里是 [GetFoglio/foglio](https://github.com/GetFoglio/foglio) 的**简体中文汉化分支**，基于官方 1.0.3。
> 只新增了 `zh-Hans` 界面语言（418 条界面文本，见 `app/Resources/zh-Hans.lproj/Localizable.strings`），**没有改动任何 Swift / Rust 代码**，因此功能、性能与官方完全一致。
> 感谢原作者的开源工作，原项目以 MIT / Apache-2.0 双许可发布。

---

## 如何获得中文界面

**方式零：直接下载（最省事）**

本仓库的 [Releases](https://github.com/chriiess/foglio/releases) 提供已在 GitHub Actions 上编译好的通用二进制 DMG（Apple silicon + Intel），下载后拖进「应用程序」即可，无需自己编译。

**方式一：装官方版，再套用汉化**

1. 从[官方 Releases](https://github.com/GetFoglio/foglio/releases/latest) 下载 `Foglio-1.0.3.dmg`，拖进「应用程序」。
2. 在本仓库运行 `scripts/apply-zh.sh`：把 `zh-Hans.lproj` 复制进 `Foglio.app`、在 `Info.plist` 注册 `zh-Hans`，并重新做 ad-hoc 签名。

```sh
git clone https://github.com/chriiess/foglio.git
cd foglio
./scripts/apply-zh.sh /Applications/Foglio.app   # 退出 Foglio、写入文件、重新签名
```

> 手动操作也可以：把 `app/Resources/zh-Hans.lproj` 拷到 `Foglio.app/Contents/Resources/`，在 `Contents/Info.plist` 的 `CFBundleLocalizations` 里加上 `zh-Hans`，然后 `codesign --force --sign - /Applications/Foglio.app`。

**方式二：从源码编译（自动包含中文）**

```sh
scripts/build.sh          # 生成 build/Foglio.app，已含英文 / 意大利文 / 简体中文
open build/Foglio.app
```

**方式三：自己打 Release**

推送任意匹配 `v*-zh*` 的标签（例如 `v1.0.3-zh1`），GitHub Actions 会自动在 macOS 运行器上编译并创建 Release：

```sh
git tag v1.0.3-zh1 && git push origin v1.0.3-zh1
```

标签里的版本号需与 `app/Info.plist` 的 `CFBundleShortVersionString` 一致；也可以在 Actions 页面手动运行 `Build & release (zh-Hans)`，只产出可下载的构建产物而不发 Release。

> 本构建为 ad-hoc 签名、未公证，首次打开会被 Gatekeeper 拦截：macOS 14 右键 → **打开**；macOS 15+ 在**系统设置 → 隐私与安全性 → 仍要打开**。

界面语言跟随系统。若系统语言不是中文而想单独给 Foglio 设成中文：**系统设置 → 通用 → 语言与地区 → 应用程序 → Foglio → 简体中文**（macOS 15 及以上支持，因为 `zh-Hans` 已在 `CFBundleLocalizations` 中登记）。

---

*Foglio* 取自意大利语「纸张」。它是一款开源的 Mac 电子表格应用，界面使用 Swift/AppKit，计算核心使用 Rust。目标很简单：快速打开并编辑日常表格，像原生 Mac 应用一样好用，同时保持小巧。

Foglio 不打算做成 Excel。它是在你需要查看、修改或填写表格时顺手打开的那款应用：原生、快速、小巧，并且能正确打开别人发来的 Excel 文件。

> **当前版本：1.0.3**（2026 年 11 月 10 日）。Foglio 已能完整处理日常表格。
> 重要文件请先备份：暂不支持真正的数据透视表和加密文件，宏会保留但从不执行（见[下方](#尚不支持)）。

如果觉得 Foglio 好用，给上游项目点个 ⭐ 能帮助更多 Mac 用户发现它。

## 更新内容

**1.0.3** — 更多文件格式。
- 带宏的工作簿（`.xlsm`）保存后仍是 `.xlsm`，并**保留宏**：VBA 工程原样写回，与工作簿、工作表关联的代码名一并保留。Foglio 从不运行或修改宏。
- 支持打开 Excel 模板（`.xltx`、`.xltm`、`.xlt`）；保存时会新建工作簿，模板本身不被改动。
- 可另存为制表符分隔文本（`.tsv`）。

**1.0.2** — 更多 Excel 文件能原样打开，保存后也保持一致。
- 修复水平滚动条（之前被画成右下角一个很小的竖条）。
- 工作表的缩放比例、「显示零值」关闭状态、默认行高以及自动筛选（范围和隐藏值）都会从文件读取并写回；每张工作表保留各自的缩放。
- 被组合的图片（产品目录、价目表）会按组保存，重新打开时位置不变。

**1.0.1** — 修复真实 Excel 文件中的问题。
- 调整窗口大小时，网格、行列表头、图表和图片实时重绘。
- 冻结窗格被 Excel 存为 `frozenSplit` 时也能正确冻结；合并单元格只绘制合并区域外框；货币符号按格式位置显示（`13,75 €`、`[$CHF-807]`）。
- 组合中的图片按 Excel 的位置摆放，含数百张图片的工作表滚动更顺滑；状态栏缩放跟随双指捏合与 ⌘-滚轮。

**1.0** — 首个公开版本。完整说明与 SHA-256 校验值见[发布页](https://github.com/GetFoglio/foglio/releases)。

## 功能特性

**像 Excel 一样专业，像 Mac 应用一样顺手**
- 原生 AppKit 界面：高性能自绘网格、真正的 macOS 文档（打开最近使用、保存/存储为、恢复、创建副本、窗口标签页、全屏、深色模式、打印与导出 PDF）。
- Excel 风格工具栏、带名称框的公式栏（输入 `B12` 或 `Sheet2!A1:C9` 直接跳转）、工作表标签（新建、重命名、复制、移动、隐藏、删除），以及显示平均值 / 计数 / 最小值 / 最大值 / 求和的状态栏。
- 单元格内编辑，沿用 Excel 的输入 / 编辑 / **点选**模式：输入公式时点击单元格或用方向键插入引用，公式和网格中的引用颜色对应。
- 函数自动补全并显示说明、参数提示（当前参数加粗）、包含约 500 个函数的「插入函数」浏览器，F4 可在 `$` 绝对引用间切换。
- 填充柄（拖动，或双击向下填充）、向下填充 ⌘D / 向右填充 ⌘R、自动求和、带相对引用的复制粘贴（也能与其他应用间以纯文本互通）、选择性粘贴（⌃⌘V：数值、格式、转置）、将内容重复粘贴到更大选区、拖动选区边框移动单元格（按 ⌥ 复制）、带方向选择的插入/删除单元格（⌃I / ⌘−）、重复上一步（⌘Y）、按同列已有文本自动补全、显示公式（⌃`）。
- 格式设置：字体与字号、加粗/斜体/下划线/删除线、文字与填充颜色（Excel 调色板）、边框、对齐、自动换行（行高自动增长）、合并后居中、数字格式（常规、数值、货币、会计专用、日期、时间、百分比、分数、科学记数、文本、自定义格式代码）及「设置单元格格式」对话框（⌘1）；Excel 文件中的条件格式会照常显示。
- 行与列：拖动调整大小（双击自动适应）、插入、删除、隐藏/取消隐藏；冻结窗格；缩放 25–400 %（双指捏合、⌥⌘+ / ⌥⌘−）；网格线开关；工作表标签颜色与拖动排序。
- 数据：升序 / 降序排序与多级「排序」对话框（自动识别标题）、带值清单的自动筛选、查找与替换（含查找全部）、定位、删除重复项、分列、**数据验证**（序列与单元格下拉、整数、小数、日期、文本长度、自定义；输入信息；停止/警告/信息提示）、**汇总**（实时 SUMIFS/COUNTIFS 汇总表，轻量版透视表）、定义名称（名称框、定义名称、名称管理器）；条件格式规则（大于/小于/介于/等于、包含文本、重复值、前/后 N 项、高于/低于平均值、色阶）；格式刷。
- **公式跟随你的语言**：在意大利语 Mac 上可输入 `=SOMMA(A1:A10;B2)`、`SE`、`CERCA.VERT`，使用 `;` 分隔符和小数逗号，与意大利语 Excel 完全一致。文件始终以 Excel 标准（英文）形式保存公式，因此在任何地方都能正常打开。另支持德语、西班牙语、法语、英语。
- **批注/备注**：带红色角标与悬停提示；**超链接**（⌘K，按住 ⌘ 点按打开）。
- **图表**（柱形图、条形图、折线图、饼图、圆环图、面积图、散点图及堆积变体）：通过「插入 ▸ 图表」或工具栏插入，可在工作表上移动/调整大小、打开属性面板；可从 `.xlsx` 读取并写回。
- **图片**：插入 ▸ 图片…（可一次选多张）、粘贴图片（⌘V）或把图片文件拖到网格上（PNG、JPEG、GIF、TIFF、HEIC 等）。移动、调整大小（拖角保持比例，按 ⇧ 可自由缩放）、方向键微调、剪切/复制/粘贴、删除。「格式 ▸ 图片」（及右键菜单）提供：**裁剪**（Excel 风格裁剪手柄；在框内拖动可移动图片；回车/Esc/点击外部完成）、重置裁剪、重置大小、**放置在单元格中** / 放置在单元格上方、上移一层/下移一层（与图表共用）、替换文字…、更改图片…、**压缩图片…**（仅当前图片或全部；删除裁剪区域；高保真、220、150 或 96 ppi；照片转为 JPEG，透明或纯色图片保持 PNG；显示压缩前后大小）。每次操作都可一步撤销。
- 打印：所有列调整为一页、可选网格线、从打印面板选择方向和纸张；图片和图表会随单元格一起打印（并导出到 PDF）。
- 界面语言：英文、意大利文、简体中文（本分支新增）。

**文件**
- `.xlsx` 读写，保留格式（字体、填充、边框、数字格式、合并单元格、列宽、行高、冻结窗格、多工作表）。
- `.xlsm` 读写与 `.xlsx` 相同；宏从不运行，另存为 `.xlsm` 时保留。
- 可打开 Excel 模板（`.xltx`、带完整格式的 `.xltm`、`.xlt`）、`.xls`、`.xlsb`、`.ods`（数值、公式与日期），以及 `.csv` / `.tsv` / `.txt`（自动识别编码、分隔符与小数分隔符）。
- 批注、数据验证、超链接、标签颜色、定义名称、条件格式、图表与图片都能从 `.xlsx` 读取并写回。
- `.xlsx` 中的图片：`xl/media/imageN.png|jpeg`（重复使用的图片只存一份）、带裁剪（`a:srcRect`）、替换文字与 `editAs`（随单元格移动和调整大小 / 仅移动 / 不移动）的 `<xdr:pic>`；图表和图片共享工作表的绘图部件并保持叠放顺序。可读取 Excel、LibreOffice、openpyxl、Apache POI 写出的图片（双单元格、单单元格和绝对定位锚点）。EMF/WMF 图片（旧版 Office 剪贴画、MathType 公式、粘贴的 Visio/Stata/图表图片）由内置图元文件播放器绘制（`app/Sources/Metafile.swift`：图形、路径、画笔、画刷、任意 Windows 字符集文本（含 Symbol 与 CJK）、内嵌位图；纯 EMF+ 记录跳过），可从文件插入并原样保存。*放置在单元格中* 保存为随单元格移动和缩放的图片（不是 Excel 365 的富值「单元格内图片」格式，因此任何 Excel 都能作为覆盖该单元格的普通图片打开）；Excel 365 的单元格内图片（`xl/richData`）读取为放置在对应单元格中的图片。
- 工作表的缩放、「显示零值」设置、默认行高和自动筛选（范围与值列表）可从 `.xlsx` 读取并写回；文件中被组合的图片保存后仍为组合。
- 可保存为 `.xlsx` 和 `.xlsm`、`.csv`（UTF-8 带 BOM；小数逗号区域用 `;` 分隔符）、`.tsv`，并可导出 PDF。

| 格式 | 打开 | 保存 |
|---|---|---|
| `.xlsx` | 上述全部内容 | ✓ |
| `.xlsm` | 同 `.xlsx`（不运行宏） | ✓ 保留宏 |
| `.xltx` / `.xltm` | 同 `.xlsx` / `.xlsm` | 新建 `.xlsx` / `.xlsm` |
| `.xls`、`.xlt`、`.xlsb`、`.ods` | 数值、公式、日期（暂不支持格式） | 另存为 `.xlsx` |
| Strict Open XML `.xlsx` | 数值与公式 | 另存为 `.xlsx` |
| `.csv`、`.tsv`、`.txt` | ✓ | `.csv`、`.tsv` |
| 加密文件、Excel 4 及更早版本、`.numbers` | — | — |

**公式** — 通过打过补丁的 [IronCalc](https://github.com/ironcalc/IronCalc) 引擎分支支持约 500 个 Excel 函数（增量重算、索引化查找、Excel 兼容性修复——见 [third_party/README.md](third_party/README.md)），包括 XLOOKUP、FILTER/SORT/UNIQUE、LET/LAMBDA、SUMIFS，以及日期、文本、统计和财务函数族。兼容性审计见 [docs/FUNCTIONS.md](docs/FUNCTIONS.md)。

### 尚不支持

真正的数据透视表（可用「汇总」）、形状/文本框/SmartArt（读取时跳过）、图片特效（边框、阴影、旋转）、运行宏、加密文件、数据条/图标集、迷你图、串式批注（显示为普通备注）。

## 速度与体积

在搭载 M4 处理器、16 GB 内存、macOS 27 的 MacBook Air 上实测（发行构建）。
细节与基准脚本见 [docs/PERFORMANCE.md](docs/PERFORMANCE.md)。

| | Foglio 1.0.x |
|---|---|
| 下载（DMG，通用二进制） | **7.7 MB** |
| 磁盘占用 | 20 MB（Apple silicon + Intel 合为一个应用） |
| 启动到首帧（热启动） | **约 0.24 秒** |
| 空白工作表内存占用 | 约 58 MB（`footprint`），空闲时 CPU 0 % |
| 打开 10 万行 `.xlsx`（30 万个公式） | 1.1 秒，约 171 MB |
| 该工作簿修改一个单元格（增量重算） | **约 16 毫秒** |
| 该工作簿完全重算 | 约 64 毫秒 |

对比：Mac App Store 上 Microsoft Excel 约 1.2 GB，Numbers 约 661 MB；LibreOffice DMG 约 299 MB（2026 年 11 月）。

**引擎改进。** Foglio 使用打过补丁的 IronCalc 0.9.1 分支，公式与结果一致，等待时间大幅缩短：

| 10,000 行表上的 1,000 个公式 | IronCalc 0.9.1 | Foglio |
|---|---|---|
| `VLOOKUP(k, A:B, 2, FALSE)` | 1,703 毫秒 | **1.3 毫秒** |
| `XLOOKUP(k, A, B)` | 1,614 毫秒 | **0.8 毫秒** |
| `INDEX(B, MATCH(k, A, 0))` | 92 毫秒 | **0.9 毫秒** |

| 工作簿 | IronCalc 0.9.1 | Foglio |
|---|---|---|
| 编辑单元格，10 万行 + 1,000 个 VLOOKUP | 18.6 秒 | **16 毫秒** |
| 编辑单元格，30 万行（90 万个公式） | 280 毫秒 | **36 毫秒** |
| 打开含 3,264 个整列 VLOOKUP 的工作簿（Apache POI 测试文件） | 11 秒 | **91 毫秒** |

## 测试与兼容性

| 测试套件 | 检查内容 | 结果（1.0.3） |
|---|---|---|
| 界面测试（`scripts/ui_tests.sh`） | 用真实键盘、鼠标事件驱动应用：编辑、选区拖动、填充、复制粘贴、排序、筛选、图表、图片、冻结窗格、缩放、保存并重新打开 | **83 / 83** |
| 核心测试（`core/`） | 合成样例上的导入/导出一致性，宏逐字节保留 | **64 / 64** |
| 带宏文件 | Apache POI 语料库中 9 个含 VBA 工程的 `.xlsm` 文件，打开并另存为 `.xlsm` | VBA 工程完全一致，代码名全部保留，9 / 9 |
| Excel 函数审计（[docs/FUNCTIONS.md](docs/FUNCTIONS.md)） | 195 个常用函数对照 Excel 文档结果 | **191 通过**，1 个错误（TREND），3 个缺失（AGGREGATE、GROUPBY、PIVOTBY） |
| 真实文件（`scripts/corpus_test.py`） | 在真实应用中打开 Apache POI 测试语料库的全部 783 个 `.xls`/`.xlsx`/`.xlsm` 文件（多来自缺陷报告的 Excel 文件及故意损坏的文件） | **738 个可打开**，0 崩溃、0 卡死。其余 45 个给出明确提示：33 个为模糊测试/畸形/XML 炸弹文件，9 个加密，3 个为 1997 年前 Excel 4 格式 |
| 公式值 | 593 个 `.xlsx`/`.xlsm` 文件中的每个公式在引擎改动前后的值 | 完全一致 |
| 增量重算 | 在 242 个 Excel 生成的工簿上各随机编辑 40 次（约 7,500 次重算）与完全重算对比 | 0 差异 |
| IronCalc 自带套件 | 3,092 个引擎测试 | 3,085 通过；7 个失败在未改动的上游同样失败（依赖日期的模板与一个序列化测试） |

运行方式：

```sh
scripts/build.sh --arm64-only && scripts/ui_tests.sh   # 真实键盘/鼠标事件驱动的界面测试
(cd core && cargo test --release)                       # 文件格式测试
scripts/corpus_test.py <电子表格文件夹>                  # 打开每个文件，报告崩溃与读取错误
IRONCALC_CHECK_INCREMENTAL=1 scripts/ui_tests.sh        # 同时校验每次增量重算
```

## 键盘快捷键（沿用 Excel for Mac 习惯）

| 操作 | 按键 |
|---|---|
| 编辑单元格 / 单元格内换行 | F2、⌥↩ / 编辑时 ⌥↩ |
| 确认并下移 / 右移 / 上移 | ↩ / ⇥ / ⇧↩ |
| 用当前输入填充选区 | ⌘↩ |
| 跳到数据边缘、扩展选择 | ⌘ 方向键、⇧⌘ 方向键 |
| 选择区域 / 整张工作表 | ⌘A，再按一次 ⌘A |
| 选择整行 / 整列 | ⇧空格 / ⌃空格 |
| 切换绝对引用 | F4 |
| 设置单元格格式 | ⌘1 |
| 向下填充 / 向右填充 | ⌘D / ⌘R |
| 粘贴数值 | ⌥⇧⌘V |
| 自动求和 | ⇧⌘T |
| 筛选 | ⇧⌘F |
| 查找 / 替换 / 定位 | ⌘F / ⌥⌘F / ⌃G |
| 插入日期 / 时间 | ⌃; / ⌘; |
| 缩放 | ⌥⌘+ / ⌥⌘− / ⌘0，双指捏合 |
| 选择性粘贴 / 重复 | ⌃⌘V / ⌘Y |
| 插入 / 删除单元格 | ⌃I / ⌘− |
| 显示公式 | ⌃` |
| 新建批注 / 链接 | ⇧F2 / ⌘K |
| 数字格式 | ⌃⇧~ ⌃⇧! ⌃⇧$ ⌃⇧% ⌃⇧# ⌃⇧@ ⌃⇧^ |
| 边框：外侧 / 无 | ⌥⌘0 / ⌥⌘− |
| 打开数据验证下拉 | ⌥↓ |
| 全部重算 | F9 或 ⌘= |
| 下一个 / 上一个工作表 | ⌃PageDown / ⌃PageUp，⌥→ / ⌥← |
| 格式刷 | 先点工具栏画刷，再选择目标区域 |

## 系统要求

- macOS 14 Sonoma 或更高版本（Apple silicon 或 Intel）

## 从源码编译

需要 Xcode Command Line Tools 与 Rust 工具链，无需完整 Xcode。

```sh
# 1. Xcode Command Line Tools（Swift 编译器、codesign、hdiutil 等）
xcode-select --install

# 2. 通过 rustup 安装 Rust（Homebrew）
brew install rustup
rustup default stable
rustup target add aarch64-apple-darwin x86_64-apple-darwin

# 3. 编译应用 → build/Foglio.app（通用 arm64 + x86_64，ad-hoc 签名）
scripts/build.sh                # 或：scripts/build.sh --arm64-only（更快，开发用）
open build/Foglio.app

# 4. 打包磁盘映像 → build/Foglio-<version>.dmg
scripts/package.sh
```

`scripts/package.sh` 只使用 Apple 自带工具（`hdiutil`、`codesign`、`notarytool`）构建应用并封装为带 `/Applications` 快捷方式的压缩 DMG。默认使用 ad-hoc 签名，首次打开时 Gatekeeper 会要求确认（macOS 14 右键 → **打开**；macOS 15 及以后在**系统设置 → 隐私与安全性 → 仍要打开**）。要生成已签名并公证的发行版：

```sh
DEVELOPER_ID="Developer ID Application: Your Name (TEAMID)" \
NOTARY_PROFILE=your-notarytool-profile \
scripts/package.sh
```

应用图标由代码生成；如需重新生成 `assets/icon-1024.png` 与 `assets/Foglio.icns`，运行 `swift scripts/make_icon.swift`。

## 架构

```
┌──────────────────────────────────────────────┐
│  app/  — Swift / AppKit 外壳                 │
│  窗口、菜单、文档、自绘网格视图               │
└──────────────────────┬───────────────────────┘
                       │  C ABI  (core/include/foglio_core.h)
┌──────────────────────▼───────────────────────┐
│  core/ — Rust 静态库 (foglio_core)           │
│  工作簿模型、公式引擎 (IronCalc)、            │
│  文件导入导出 (calamine, csv, …)              │
└──────────────────────────────────────────────┘
```

- **`core/`** 是编译为静态库的 Rust crate，封装 IronCalc 的工作簿模型并暴露一个精简的纯 C 接口（`core/include/foglio_core.h`）：打开与保存文件、编辑单元格、返回可直接绘制的可见单元格批数据。
- **`app/`** 是 Swift/AppKit 应用，直接链接该静态库（通过 Objective-C 桥接头文件，无框架、无 FFI 生成器），并用为大数据量快速滚动优化的自绘 `NSView` 网格绘制工作表。
- **`scripts/`** 存放构建、打包与图标脚本。构建只使用 `cargo` 与 `swiftc`，没有 Xcode 工程。
- 官网 [getfoglio.app](https://getfoglio.app) 位于独立仓库：[Acid236/foglio-site](https://github.com/Acid236/foglio-site)。

## 参与贡献

欢迎贡献——见 [CONTRIBUTING.md](CONTRIBUTING.md)。
本汉化分支的译文、遗漏修正与术语讨论，请直接在本仓库提 Issue 或 PR。

## 致谢

Foglio 站在这些项目的肩膀上：

- [IronCalc](https://github.com/ironcalc/IronCalc) — 电子表格引擎：公式解析与求值、工作簿模型及 `.xlsx` 支持（MIT / Apache-2.0）。
- [calamine](https://github.com/tafia/calamine) — 快速读取 `.xls`、`.xlsx` 与 `.ods` 文件（MIT）。
- `core/Cargo.toml` 中列出的众多其他开源 Rust crate。

Foglio 是独立项目，与 Microsoft、Apple 或 IronCalc 项目无关联，也未获其认可。"Excel" 是 Microsoft Corporation 的商标。

## 许可

可在以下任一许可下使用：

- Apache License, Version 2.0（[LICENSE-APACHE](LICENSE-APACHE)）
- MIT 许可（[LICENSE-MIT](LICENSE-MIT)）

任选其一。除非你明确声明，否则依据 Apache-2.0 许可，你提交给 Foglio 的任何贡献都同时按上述两种许可双许可，无需附加条款或条件。

---

## 其他语言

英文与意大利文说明请见上游仓库：[GetFoglio/foglio README](https://github.com/GetFoglio/foglio#readme)。
