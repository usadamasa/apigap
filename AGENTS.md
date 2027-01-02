# AGENTS.md

## 実在サイトの情報を書かない

リポジトリと GitHub に残る記述 (コード、テスト、コメント、README、この AGENTS.md、ファイル名、commit message、
ブランチ名、PR、issue) には、実在サイトを特定できる情報を書かない。
対象は実在サイトの URL とサイト名、そのサイトの識別子の実例、apigap の由来になったリポジトリへの言及。

フィクスチャのホストには `example.com` など例示用の予約ドメインを使い、パスと識別子も架空のものにする。
サイト固有の設定は利用側リポジトリの `apigap.yaml` とシナリオ YAML に置く。

apigap は汎用ツールとして公開する前提なので、特定のサイトに結びつく情報を切り離しておく。

## PR のラベル

- PR の本文に、閉じる issue を `Closes #N` で 1 行ずつ書く。pr-labels workflow が issue の種類のラベルを PR へ写す。
- issue を閉じない PR は、`gh pr create --label` で種類のラベルを付けて作る。選び方は `github-ops:labeling-github-issues` skill。
