# PolyU Academic Presentation Templates

**两种风格的 PowerPoint 模板，以及对应的 LaTeX Beamer 参考实现。**
适用于课程汇报、文献汇报、组会、学术展示和项目答辩。原始 PowerPoint 设计：**Shentao Yan（YAN SHENTAO）**。

> 个人制作的非官方模板，与香港理工大学不存在官方发布或背书关系。

## 选择风格

| 风格 | PowerPoint | Beamer 源码 | PDF 示例 | 设计特点 |
| --- | --- | --- | --- | --- |
| **PolyU Burgundy Classic / 酒红经典** | [下载 PPTX](powerpoint/PolyU-Burgundy-Classic.pptx) | [classic.tex](beamer/classic.tex) | [查看 PDF](beamer/classic.pdf) | 酒红色通栏页眉、衬线标题、右侧编号章节目录，适合正式报告与答辩 |
| **PolyU Campus Minimal / 校园简约** | [下载 PPTX](powerpoint/PolyU-Campus-Minimal.pptx) | [minimal.tex](beamer/minimal.tex) | [查看 PDF](beamer/minimal.pdf) | 白底留白、侧边红色标记、校园建筑封面、左侧章节目录，适合课程展示与组会 |

两套均为 **16:9**。Classic 对应原 V1，共 20 页；Minimal 对应原 V2，共 16 页。

### Burgundy Classic

![Classic cover](previews/burgundy-classic-cover.png)
![Classic section index](previews/burgundy-classic-section.png)
![Classic content layout](previews/burgundy-classic-content.png)

### Campus Minimal

![Minimal cover](previews/campus-minimal-cover.png)
![Minimal section index](previews/campus-minimal-section.png)
![Minimal content layout](previews/campus-minimal-content.png)

## PowerPoint 使用方法

1. 下载所选 `.pptx` 文件，另存为自己的报告。
2. 修改封面标题、姓名、课程或单位、日期，按需复制内容页和章节页。
3. 在“视图 → 幻灯片母版”中统一调整页眉、标志和重复元素。
4. 完成后检查字体替换、图表、页码与参考文献，再导出 PDF。

PPTX 保留原始设计中的航空维修与预测性维护案例，用来展示图文、表格和图表的排版；它们不是空白 POTX 文件。**案例中的数值、结论和参考文献未经本仓库重新核验，请勿直接作为研究证据使用。** 公开副本已将 V2 封面姓名、学号和邮箱替换为占位符；源文件中的设计署名保留。

### 字体和配色

- 标题：**Cambria**；英文正文：**Raleway**。
- 主色：`#A02337`；深酒红：`#8F1329`。
- 辅色：浅蓝 `#A3CFEC`、深灰 `#454545`、浅灰 `#E4E4E4`。
- 未安装原字体时，PowerPoint 可能替换字体并改变换行；请在实际展示设备上检查。

## Beamer 快速开始

Beamer 为参考重建，保留主要配色、封面构图、页眉、编号目录和结束页特征，**不是 PPTX 的逐页转换或像素级复刻**。代码中的文字、公式、表格和目录均可编辑，校园照片与标志为独立图像资源。

### 本地编译

推荐使用安装完整常用宏包的 TeX Live 或 MiKTeX，选择 **XeLaTeX**。在 `beamer/` 目录执行：

```sh
xelatex -interaction=nonstopmode -halt-on-error classic.tex
xelatex -interaction=nonstopmode -halt-on-error classic.tex
xelatex -interaction=nonstopmode -halt-on-error minimal.tex
xelatex -interaction=nonstopmode -halt-on-error minimal.tex
```

需要两轮编译以更新目录和总页数。Windows PowerShell 也可在 `beamer/` 运行 `./build.ps1`；安装了 latexmk 的环境可以运行 `latexmk classic.tex` 或 `latexmk minimal.tex`。

主要依赖：`beamer`、`tikz/pgf`、`fontspec`、`booktabs`、`amsmath`、`graphicx`。缺少宏包时，请通过 TeX 发行版安装。若系统没有 Cambria 或静态版 Raleway（Raleway-Regular），主题会分别使用 TeX Gyre Termes 与 TeX Gyre Heros。

### Overleaf

1. 下载仓库 ZIP 并解压，将 **`beamer/` 里面的全部文件及 `assets/` 文件夹**打包上传为项目，确保 `.sty` 与 `.tex` 位于项目根目录。
2. 编译器选 **XeLaTeX**。
3. 将 `classic.tex` 或 `minimal.tex` 设为主文档，重新编译。

### 中文支持

两份示例中均预留以下语句，取消注释即可使用中文，并继续用 XeLaTeX 编译：

```tex
\usepackage[fontset=fandol]{ctex}
```

需要安装 `ctex` 和 Fandol 字体包。中文字体由 ctex 管理，英文字体按主题设置。

### 修改内容和风格

```tex
\documentclass[aspectratio=169,10pt]{beamer}
\usetheme[style=classic]{PolyUReference} % 或 style=minimal
\title{你的报告标题}
\author{你的姓名}
\institute{院系 / 单位}
\date{报告日期}
```

- `\section{...}`：自动生成相应章节过渡页；目录按实际章节更新。
- `\exhibit{1}{图表标题}`：添加示例图表标题。
- `\sources{来源说明}`：添加小字号来源说明。
- `\closingframe`：插入酒红色结束页。
- 在 `beamerthemePolyUReference.sty` 中修改颜色、字体、页眉和封面。
- 内容示例包括普通项目符号、双栏、数学公式、三线表、插图占位符和参考文献占位页。占位内容均需替换。

### 替换双栏插图占位框

两份示例的 `Figures and Discussion` 页都在左侧 `.55\textwidth` 列中预留了图框。将图表文件（例如 `my-figure.pdf`）放在所选 `.tex` 同级目录，删除该列中的 `\fbox{\parbox...}` 占位行，换成以下语句；保留 `\exhibit` 和 `\sources`，并改为真实图题与来源：

```tex
\includegraphics[width=\linewidth,height=.48\textheight,keepaspectratio]{my-figure.pdf}
```

- `\linewidth` 采用当前位置的排版宽度，避免按整页宽度设置固定尺寸而超出左列。
- 同时限制宽、高并使用 `keepaspectratio`，可以在不拉伸图像的情况下容纳宽图或高图。如果图题、来源或内容仍被挤出页面，进一步减小高度，或将复杂图表拆页。
- 矢量图表优先导出 PDF，照片用 PNG/JPG；多页 PDF 如需插入第 2 页，可在方括号中加入 `page=2`。修改后重新编译，并检查实际 PDF 中的图题、来源和坐标轴标签是否清晰。

## 文件结构

```text
powerpoint/
  PolyU-Burgundy-Classic.pptx
  PolyU-Campus-Minimal.pptx
beamer/
  classic.tex / classic.pdf
  minimal.tex / minimal.pdf
  beamerthemePolyUReference.sty
  build.ps1
  latexmkrc
  assets/
    polyu-logo.png
    campus-building.png
previews/
  ... PowerPoint 与 Beamer 预览图
```

## Beamer 预览

![Classic Beamer cover](previews/beamer-classic-cover.png)
![Minimal Beamer cover](previews/beamer-minimal-cover.png)

两份 PDF 示例各 13 页，已使用 XeLaTeX 编译并检查版面。

## 来源与使用范围

PowerPoint 模板由 Shentao Yan 自行设计并提供；Beamer 参考代码根据这两份模板整理。仓库面向课程与学术展示场景，欢迎在使用时注明原始设计者与仓库来源。

校徽、校名、校园建筑图片以及 PPTX 中的第三方图片、图表和引文保留其各自权利归属；公开上传不意味着这些素材被重新授权，也不意味着报告获得学校认可。仓库未为全部内容附加统一开源许可证。用于其他单位时，请替换标志与校园图片，并检查所用素材的授权条件。

## English

Two unofficial, personally designed PolyU-inspired PowerPoint styles, accompanied by editable Beamer reference implementations for course reports, research seminars and academic presentations. Choose **Burgundy Classic** for a full burgundy title bar, or **Campus Minimal** for a white canvas and campus cover. Compile the `.tex` examples twice with XeLaTeX from `beamer/`; the theme provides font fallbacks. The PowerPoint files retain illustrative aviation-maintenance content, which has not been independently fact-checked. University branding and third-party assets retain their respective rights. These are not official university templates.
