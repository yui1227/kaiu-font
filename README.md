# kaiu-font

讓 Claude 在產生或轉換中文文件（PDF、Word、PowerPoint、圖表）時，先在工作環境裝好標楷體（DFKai-SB），避免轉 PDF 時字型被換掉。

## 不附字型檔

標楷體（`kaiu.ttf`）是華康科技的商用字型，隨 Windows 附贈，不能公開散布，所以這個 repo **不包含字型檔**。請自行從你合法擁有的 Windows 取得：

1. 打開 `C:\Windows\Fonts`，找到「標楷體 一般」，複製出來，得到 `kaiu.ttf`
2. 放進 `kaiu-font/assets/kaiu.ttf`（檔名需為小寫 `kaiu.ttf`）

## 打包成技能

```bash
cd <repo 根目錄>
zip -r kaiu-font.skill kaiu-font
```

把 `kaiu-font.skill` 上傳到 Claude 的技能設定即可。

## 結構

```
kaiu-font/
├── SKILL.md                # 技能說明：何時安裝、怎麼檢查
├── assets/kaiu.ttf         # 自行放入（已被 .gitignore 排除）
└── scripts/install_font.sh # 安裝到 ~/.local/share/fonts 並更新 fontconfig
```

## 想直接附字型？

可改用開放授權的 [全字庫正楷體（TW-Kai）](https://www.cns11643.gov.tw/) 或教育部標準楷書，使用前請先確認各自的授權條款。
