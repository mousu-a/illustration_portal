# PR作成時の注意事項

PR作成時、descriptionは以下の形式に沿うようにする。

```markdown
## Issue

- #4665（これは例にしている Issue の番号）

## 概要（1〜2行で簡潔に）

管理画面の企業一覧の企業名をリンクに置き換えました。

---

closes #4565（これは例にしている Issue の番号）
```

# スケジュールタスクの自動実行ルール

Desktop Scheduled Task「毎日の自動開発タスク」実行中は、以下を自動で行うことが許可されています：

- ブランチ作成（`git switch -c feature/...`）
- commit & push
- PR作成
- CI失敗時の修正とpush
- レビューコメントへの対応とpush

**実行時間**: 毎日9:00〜14:00（14時までに終わらない場合は`docs/todo.md`に進捗を記録）

# モデル使い分けルール

- 実装のPLAN作成時は **Opus** を使用する
- それ以外の作業（実装・調査・レビュー・ドキュメント作成など）は **Sonnet** を使用する
- プランの敵対的レビュー（`adversarial-plan-reviewer`）は **Opus** を使用する

# プラン作成ルール

## PRの小分け

- 調査の結果、変更が大きくなりそうなとき（目安：変更ファイル6つ以上、または差分200行以上。テストと自動生成ファイルは数えない）や、1つのPRに目的が2つ以上混ざるときは、プランのHTMLを作るのを止めて、先に小分けを提案する
- 提案は「これとこれに分けられそう」と具体的に出し、AskUserQuestionでmousuが決めてから、PRごとにプランを作る（出し方は [.claude/plan-guide.md](.claude/plan-guide.md)）

## プランの見せ方

- プランを作るときは、必ず [.claude/plan-guide.md](.claude/plan-guide.md) を参照して、その手順と構成で作る
- プランは、リッチで1つで完結するHTMLドキュメントとして、Artifactで出す。載せるのはプラン本体のみ（レビュー結果は載せない）
- Artifactは非公開のまま出す。共有するかはmousuが決める

## AI向けのPLAN

- HTMLがmousuに承認されたあと、実装するAI向けのPLANを `docs/ai-plans/issue-<番号>.md` に作る（Issueがないときは、ブランチ名の `/` を `-` に変えた名前。コミットしない。人間は読まない）。書き方と構成は .claude/plan-guide.md に従う
- 実装は、このPLANを読んで、TDDで進める
- 承認のあとで内容が変わったら、HTMLとAI向けのPLANの両方を直し、更新したHTMLを再提示して、再承認をもらってから実装を続ける

## プランのレビュー

- mousuに承認を求める前に、サブエージェント `adversarial-plan-reviewer` でプランを敵対的にレビューする
- 重大度が高・中の指摘はプランに反映してから、mousuに見せる
