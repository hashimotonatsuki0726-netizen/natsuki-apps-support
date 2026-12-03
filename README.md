# 12アプリ共通プライバシーポリシー（公開用）

App Store申請に必要な、12本のアプリ共通プライバシーポリシーの原稿です。

- 対象アプリ：禁酒クエストZ／ハイジと禁煙／夜遊び我慢クエストZ／なに着る？／計画｜建物実例 ○×マスター／親御アラート／サブスク見直し帳／あと何日？／トラログ👍／世界カメラ｜いまの絶景マップ／横浜花博ナビ 2027
- 作成日：2026-11-29（最終更新：2026-12-03 『絶禁！エナドリZ』追加／2026-12-02 『サブスク見直し帳』『世界カメラ｜いまの絶景マップ』追加）

## ファイル

| ファイル | 用途 |
| --- | --- |
| `index.html` | 公開用ページ本体（GitHub Pages のトップに置く） |
| `privacy-policy.md` | 同じ内容のMarkdown版（note等へ貼る場合・校正用） |
| `app-store-privacy-notes.md` | App Store Connect の「Appのプライバシー」入力内容の下書きと、申請前チェックリスト |

## 公開手順（GitHub Pages・無料）

GitHub Pages はリポジトリが **Public** である必要があります。現在の5リポジトリ（kenchiku-master／kinen-quest／-kinshu-quest／yoasobi-quest／kyounofuku）はすべて Private で、
連携中のGitHubトークンには新規リポジトリ作成権限がないため、次の1ステップだけ本人の操作が必要です。

1. Safariで <https://github.com/new> を開く
   - **Repository name**：`natsuki-apps-support`
   - **Public** を選ぶ（PrivateだとGitHub Pagesが使えません）
   - 「Add a README file」はチェックしたままでOK → **Create repository**
2. 以降はこちら側で、このフォルダの中身をそのリポジトリへ push し、Settings → Pages で
   Branch を `main` / フォルダを `/ (root)` に設定します。
3. 公開URL（予定）：`https://hashimotonatsuki0726-netizen.github.io/natsuki-apps-support/`

このフォルダの `publish.sh` が、push と Pages の有効化（main / root）まで自動で行います。

```bash
bash publish.sh
```

### 代替（リポジトリを作りたくない場合）

- **noteの有料/無料記事**として同じ本文を公開する（`privacy-policy.md` を貼るだけ）。URLはnoteの記事URL。
  App Store審査では「プライバシーポリシーURL」として通用しますが、アプリごとに同じURLを使う場合は
  本文の「適用範囲」に7アプリ名が並んでいることが分かる必要があります（本原稿は記載済み）。
- **Google ドキュメント**を「リンクを知っている全員が閲覧可」で公開し、そのURLを使う方法もあります
  （見た目はシンプルですが、審査上は有効です）。

## 更新するとき

1. `index.html` と `privacy-policy.md` の両方を同じ内容に直す（「最終更新日」も更新）
2. push すれば数十秒〜数分で公開ページに反映される
