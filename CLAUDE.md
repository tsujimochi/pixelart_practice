# CLAUDE.md

ドット絵（Aseprite）を練習するためのプロジェクト。Git はバックアップと履歴管理が主目的。

## ディレクトリ構成

- `works/` Aseprite ソース（`.aseprite`）
  - `works/2026/NNN_題材/` 作品単位（連番 + キャラ名など。例: `017_バター/017_バター.aseprite`）。同じ題材の別版は `_v2` / `_bk` / `_2` などの接尾辞で同フォルダに置く。`.gif` や参考 `.png`、タイムラプス動画（`*_timelapse_frame1.mp4`）が同居することもある
  - `works/2026/output/` 作品のエクスポート画像（`NNN_題材.png` / `.gif`）
  - `works/daily_works/` 日々の練習。命名は `YYYY-MM-DD_題材_サイズ.aseprite`（2025 年分）と `YYYYMMDD-N.aseprite`（2026 年分、N は当日の連番）が混在。`practice_32x32*.aseprite` などの単発ファイルもある
  - `works/daily_works/exports/` daily_works の書き出し PNG（`NN.png` 形式）
- `gallery/YYYY/<名前>/` 2025 年分のエクスポート（GIF）。`scripts/export_previews.bat` の出力先でもある
- `palettes/` パレット（`.gpl`）: `calm_gb5` / `calm_gb8` / `calm_gb8_mono` / `dot_practice_palettes`
- `scripts/` Aseprite CLI 用の Windows `.bat`（リポジトリルートから実行）
  - `export_previews.bat` 1 ファイルを PNG/GIF に書き出し（出力先 `gallery\YYYY\<basename>\`）
  - `export_all.bat` `works\` 以下の全 `.ase`/`.aseprite` を上記で一括書き出し
  - `make_week_summary.bat` `gallery/` から `docs\index.html` を生成
- `README.md` 初期のテンプレート説明。`logs/` `docs/` など実在しないフォルダの記述が残っているので、構成の正は本ファイル

制作は主に Windows 上の Aseprite で行われる。このリポジトリは Linux 側でも見えるため、`.bat` は実行せず内容の確認・編集のみ行う。

## Git 運用

- リモート: `origin` = `git@github.com:tsujimochi/pixelart_practice.git`
- ブランチは `main` のみ。PR は作らず、直接 `main` に push する
- `.aseprite` / `.ase` / `.gif` / `.png` は Git LFS 管理（`.gitattributes` 参照）。`.mp4` は LFS 対象外
- Linux 環境には `git lfs` が未導入のことがある（`git lfs` が使えない場合、LFS 確認ができないのでユーザーに伝える）
- `.gitignore` 対象（コミットしない）: `*_timelapse/`（タイムラプスの中間フレーム PNG）、Aseprite の一時・バックアップファイル、OS/エディタ生成物、`.claude/settings.local.json`

### commit -> push のタイミング

要所で `git commit` -> `git push origin main` まで行う。

- 作品・パレット・スクリプトの追加や更新が一区切りついたとき
- ファイルの移動・削除・リネームを行ったとき
- `.gitignore` / `.gitattributes` / `CLAUDE.md` / `README.md` を変更したとき
- 作業セッションの終わり（未コミットの変更を残さない）

### コミットの作り方

- `git add -A` の前に `git status` で内容を確認し、不要物（タイムラプスフレーム等）が混ざっていないか見る
- メッセージは日本語で簡潔に。例: `2026-03-20 分の作品を追加`、`パレット calm_gb8 を追加`、`docs: CLAUDE.md を更新`
- 大きなバイナリを追加した場合は、push 前に `git lfs ls-files` で LFS 管理になっていることを確認する
- force push や履歴の書き換えはユーザーの明示的な指示がない限り行わない
