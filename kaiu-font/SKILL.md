---
name: kaiu-font
description: 標楷體字型（DFKai-SB, kaiu.ttf）。產生或轉換任何含中文的 PDF、Word、PowerPoint、圖表或圖片前，或使用者提到標楷體／DFKai-SB／楷書時，先用這個技能裝好字型。
---

# 標楷體（DFKai-SB）

工作環境預設沒有標楷體，LibreOffice 轉 PDF 時會被換成 Noto 等字型。字型檔放在 `assets/kaiu.ttf`，由使用者自行放入（repo 不附字型）。如果安裝腳本回報找不到字型，請使用者提供 kaiu.ttf，不要改用其他字型冒充標楷體。

## 何時用

- 把 .docx / .pptx / .xlsx 轉成 PDF，而文件裡有中文（特別是指定了「標楷體」或「DFKai-SB」）
- 產生含中文的 PDF、圖表、圖片，使用者要標楷體
- 使用者說「字型跑掉」「標楷體沒有」

## 步驟

1. 轉檔或繪圖前先安裝（每個新工作階段都要做一次）：

   ```bash
   bash <本技能目錄>/scripts/install_font.sh
   ```

   會把字型複製到 `~/.local/share/fonts/` 並更新 fontconfig 快取，輸出應顯示 `kaiu.ttf: "DFKai-SB"`。

2. 正常用 LibreOffice 轉檔：`soffice --headless --convert-to pdf file.docx`

3. 檢查有沒有真的嵌入：`pdffonts file.pdf` 應出現 `DFKaiShu-SB-Estd-BF`。沒有的話，代表文件裡指定的字型名稱不是標楷體，就要回頭看文件設定。

## 文件裡的字型名稱

- Word 要讓中文用標楷體，要設定 East Asian 字型：python-docx 寫法是 `run._element.rPr.rFonts.set(qn('w:eastAsia'), '標楷體')`。「標楷體」和「DFKai-SB」兩個名稱都認得到。
- fontconfig 指令裡的 `-` 有特殊意義，要寫成 `fc-match 'DFKai\-SB'`，或直接用 `fc-match 標楷體`。

## 其他工具

- matplotlib：`from matplotlib import font_manager; font_manager.fontManager.addfont(path); plt.rcParams['font.family'] = 'DFKai-SB'`
- reportlab：`pdfmetrics.registerFont(TTFont('DFKai-SB', path))`
- Pillow：`ImageFont.truetype(path, size)`

`path` 用安裝後的 `~/.local/share/fonts/kaiu.ttf`。

## 注意

標楷體是華康隨 Windows 附的商用字型，只用在使用者自己的文件上。不要把字型檔本身放進 artifact 或另外散布；PDF 裡內嵌的字型子集沒問題。
