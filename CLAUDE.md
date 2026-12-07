# CLAUDE.md

ドット絵（Aseprite）を練習するためのプロジェクト。Git はバックアップと履歴管理が主目的。

## ディレクトリ構成

- `works/` Aseprite ソース（`.aseprite`）。`works/2026/NNN_題材/` は作品単位、`works/daily_works/` は日々の練習
- `gallery/` エクスポートされた GIF など
- `palettes/` パレット（`.gpl`）
- `scripts/` Aseprite CLI 用の `.bat`

## Git 運用

- リモート: `origin` = `git@github.com:tsujimochi/pixelart_practice.git`
- ブランチは `main` のみ。PR は作らず、直接 `main` に push する
- `.aseprite` / `.ase` / `.gif` / `.png` は Git LFS 管理（`.gitattributes` 参照）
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
