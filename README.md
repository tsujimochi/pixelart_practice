
# 🎨 ドット絵練習リポジトリ テンプレート

このリポジトリは、**日々のドット絵練習を記録・整理・振り返るための最小構成**です。  
Aseprite で描いた `.ase` ファイルを Git + Git LFS で管理し、  
自動で PNG / GIF を出力・保存する仕組みを備えています。

---

## 🗂️ フォルダ構成のルール

```
/works/YYYY/YYMMDD_題材名/      # Asepriteソース（.ase / .aseprite）
/gallery/YYYY/YYMMDD_題材名/    # エクスポートされたPNG / GIF
/logs/practice_log.csv          # 練習ログ（CSV形式）
/scripts/                       # Aseprite CLI向けスクリプト
/docs/                          # 任意（GitHub Pages向けギャラリーHTML）
```

📌 **ファイル命名規則の例**  
```
2025-10-26_apple_16x16_gb4.aseprite
```
日付_題材_キャンバスサイズ_パレット名  
アニメーションの場合は `_f4`（4フレームなど）を追加すると整理しやすいです。

---

## ⚙️ 初期設定手順

```bash
git init
git lfs install
git lfs track "*.ase" "*.aseprite" "*.png" "*.gif"
git add .gitattributes
git add .
git commit -m "chore: 初期設定（ドット絵練習テンプレート）"
git remote add origin <YOUR_REPO_URL>
git push -u origin main
```

> `.ase` / `.aseprite` ファイルはバイナリデータなので、LFS（Large File Storage）での管理を推奨します。  
> PNG/GIFだけを残したい場合はLFSを使わずに運用してもOKです。

---

## 🧾 練習ログ（practice_log.csv）

| 列名 | 内容の例 |
|------|-----------|
| date | 2025-10-26 |
| time_spent_min | 45 |
| canvas | 16x16 |
| palette | gb4 |
| subject | apple |
| type | object |
| frames | 1 |
| notes | 球体の陰影練習。光源右上。 |
| rating | 3 |

---

## 🧰 Aseprite CLI での出力スクリプト

### ▶️ 単体ファイルの出力
```bash
bash scripts/export_previews.sh works/2025/2025-10-26_apple_16x16_gb4.aseprite
```

### ▶️ 全作品を一括出力
```bash
bash scripts/export_all.sh
```

---

## 🌐 GitHub Pages でギャラリー化（任意）

```bash
bash scripts/make_week_summary.sh
```

GitHub Pagesを `/docs` から公開する設定にすると、
`/gallery` 内のPNGを自動でインデックス化して表示します。

---

## 🗒️ コミットメッセージ例

| 用途 | 例 |
|------|----|
| 新作追加 | `feat(works): 2025-10-26 りんご 16x16 (gb4)` |
| ギャラリー更新 | `chore(gallery): 週次エクスポート更新` |
| ドキュメント更新 | `docs: ギャラリーインデックス更新` |
| 練習ログ追記 | `data(logs): 2025-10-26 練習記録を追加` |

---

## 💡 運用のヒント

- **1フォルダ1作品ルール**にしておくと整理しやすい  
- `.ase` ファイルは定期的にバックアップ  
- 毎週日曜に `make_week_summary.sh` で振り返り  
- SNS投稿時は `#dotart #pixelpractice` タグ推奨

---

## 🎯 このテンプレの目的

- 日々の練習を「資産」として蓄積する  
- 数ヶ月後に自分の成長を可視化できる  
- ソース・出力・記録を一元管理する  

---
