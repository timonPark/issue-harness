# Issue Harness

[English](README.md) | [한국어](README.ko.md) | [中文](README.zh.md) | **日本語** | [Latina](README.la.md)

> **Claude Code のための Issue 駆動開発ハーネス。**
> Issue ひとつを、登録から実装、レビュー、マージ、振り返りまで決まった手順で処理させる。どの言語のリポジトリにもコピーして使える。

同じモデルでもこのハーネスを適用すると毎回同じやり方で働き、行ったことはすべて記録に残る。

- **人が決めるのは決まった場所だけ**：登録では復唱（play-back）での質問、サブ Issue の一覧、下書き、Issue の順序の確認；処理ではユーザーにしか決められない質問、バグの再現、完了確認、PR レビュー；構造点検では推薦された候補の確認。それ以外はハーネスが進める。
- **すべての段階が記録される**：Issue ごとに `work_history/` のファイルひとつに、行ったこと、根拠、中断した時刻が積み重なる。途中で切れても続きから再開できる。元に戻しにくい決定は理由とともに短い決定記録として、用語は用語集に残し、その後の Issue と構造点検は両方に従う。
- **終わった作業は別のエージェントがレビューし、そのレビューも検証する**：PR の前に、変更を作っていないエージェントがコードも文書もレビューする。事実と確認できた指摘だけを反映し、追加したテストは実際に失敗し得るかを確かめ、レビューのあとに変わったところはもう一度確認する。
- **実際に動かしてみる**：AI や外部サービスのように外部に依存する機能は、PR の前に実際に動かして結果まで確認する。PR レビューを依頼するときは、画面が変わったかとその見方も伝える。「速く」「小さく」のような数値目標は、まず測り方を作り、同じ方法で測った前後の値を残す。リファクタリングでは前後のテスト結果を記録し、差があれば理由を明らかにして、壊れたテストや消えたテストを見逃さない。
- **ハーネスが自ら良くなる**：Issue ごとの振り返りで作業環境を直し、マイルストーンごとの構造点検でコード構造を整える。エージェントの間違いは間違い帳に記録し、繰り返されていないかを見る。振り返りは起きたことを一度ですべて見直し、別のエージェントが反論しきれなかった提案だけを示し、その提案を処理する Issue は新しい提案を出さない。
- **言語に依存しない**：Markdown 文書とシェルスクリプトだけ。プロジェクトごとに違う値は設定表ひとつに書く。

文書、スクリプト、Issue、PR、記録は英語である（`docs/` も英語）。韓国語テンプレート全体は [`ko` ブランチ](https://github.com/timonPark/issue-harness/tree/ko) にあり、変更はまず英語版（`main`）に入れ、その韓国語版を `ko` に反映する。

## コマンド

- `/issue-new <状況またはファイル>`：依頼を **エピック** ひとつと **サブ Issue** に分けて GitHub に登録する。すでに受け入れた振り返りの提案は、一覧・ユーザー・順序の確認で止まらずにまとめて登録する。登録で文書を変えたときは、ユーザー確認を省かない。
- `/issue <番号>`：サブ Issue ひとつを **before → 分岐 → after** の順に処理する。リポジトリの隣に Issue 専用の worktree とブランチを作り、実装し、レビューし、PR を出し、マージし、振り返る。
- `/structure`：コード全体を読み、**深くできる候補** を見つけて報告書で示す。コードは直さない。マイルストーンの終わりにも実行する。

進捗は Issue ごとに `work_history/` の記録ファイルひとつに積み重なり（`scripts/work_history.sh` で作成・編集する）、GitHub プロジェクト（カンバン、WBS、ダッシュボード）に状態と日付が入る。

## ワークフロー

### Issue の登録：`/issue-new`

```mermaid
flowchart LR
  IN(["situation or file"]) --> R1["Read the input"] --> R2["Survey"] --> R3["Play back<br/>ask in rounds until<br/>no question is left,<br/>settled terms into<br/>the glossary"]
  R3 --> R4["Epic draft"] --> R5["Sub-issue drafts"] --> R5L{{"List confirmation<br/>(two or more)"}} --> R6["Draft check"]
  R6 --> R7{{"User confirmation"}}
  R5 -. "accepted retrospective<br/>proposals: no stop" .-> R6
  R6 -. "accepted retrospective proposals,<br/>no document changed" .-> R8
  R7 -->|feedback to fix| R4
  R7 -->|may register| R8["Publish<br/>changed documents first (if any),<br/>then the issues"] --> R9["Add to the project"] --> R10G{{"Order confirmation<br/>diagram (two or more)"}} --> R10(["Notify"])

  R9 -. "accepted retrospective proposals:<br/>diagram, no stop" .-> R10

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class R5L,R7,R10G wait
```

### Issue の処理：`/issue <番号>`

```mermaid
flowchart TD
  START(["/issue number"]) --> BEFORE

  subgraph BEFORE["before (common)"]
    direction LR
    B1["Read the issue"] --> B2["Worktree · branch"] --> B3["Create the record · mark in progress"] --> B4["Brainstorming<br/>with the glossary and<br/>the decision records"] --> B5["Confirm the category"] --> B6["Check past records"] --> B7["Plan"]
  end

  BEFORE --> CAT{"One category code"}
  CAT --> FEAT["FEAT<br/>TDD → real check"]
  CAT --> FIX["FIX<br/>wait for reproduction → fix"]
  CAT --> REF["REFACTOR<br/>record test result → refactor → compare"]
  CAT --> DATA["DATA<br/>patch → completion check"]
  CAT --> DOCS["DOCS<br/>write the documents"]
  CAT --> CHORE["CHORE<br/>set up the environment"]
  CAT --> RES["RESEARCH<br/>research · exploration → completion check"]
  FEAT & FIX & REF & DATA & DOCS & CHORE & RES --> AFTER

  subgraph AFTER["after (common)"]
    direction LR
    A1["Tests and checks"] --> AR["Independent review<br/>→ verify → apply<br/>→ check of later changes"] --> A2["Commit · PR"] --> A3{{"PR review"}} --> A4["Merge"] --> A5["Retrospective"] --> A6["Final record"] --> A7["Close the issue"] --> A8["Worktree · branch cleanup"]
  end
  A4 -. "conflict: resolve · check again" .-> A1

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class A3 wait
```

ユーザーを待って止まる場所は五つ：ブレインストーミングでユーザーにしか決められないことが出たとき、`FIX` のバグ再現（テストで再現する Issue は除く）、取り消せない操作を実環境で実行する前（`FEAT` の実際の確認、`DATA` のパッチ）、`DATA`・`RESEARCH` の完了確認（ユーザーが自分で作業した `CHORE` も）、PR レビュー。それ以外は続けて進める。

| カテゴリコード | Issue カテゴリ |
|---|---|
| `FEAT` | 機能開発 |
| `FIX` | バグ修正 |
| `REFACTOR` | リファクタリングと改善 |
| `DATA` | データパッチ |
| `DOCS` | ドキュメント作成 |
| `CHORE` | 環境・設定 |
| `RESEARCH` | 調査 |

### 構造点検：`/structure`

```mermaid
flowchart LR
  S1["Read<br/>whole code and git log,<br/>glossary, decision records"] --> S2["Find candidates"] --> S3["Filter<br/>deletion test · strength"] --> S4["Report"] --> S5{{"Confirm the recommendation"}}
  S5 -->|do| S6{{"Shape<br/>conversation"}} --> S7["Register issues<br/>REFACTOR"]
  S5 -.->|none| S7D["Commit recorded<br/>rejections (if any)"] --> S8(["End"])

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class S5,S6 wait
```

登録した `REFACTOR` Issue は次のマイルストーンを始める前に処理する。

各段階で行うことと完了の状態は [docs/issue-workflow/README.md](docs/issue-workflow/README.md)、[registration.md](docs/issue-workflow/registration.md)、[structure-review.md](docs/issue-workflow/structure-review.md) に、止まる場所と戻る道まで描いた詳しい図は [docs/diagrams/](docs/diagrams/) にある（いずれも英語）。

## 含まれるもの

| パス | 内容 |
|---|---|
| `CLAUDE-snippet.md` | リポジトリの `CLAUDE.md` が `@CLAUDE-snippet.md` で取り込むルール。**プロジェクト設定表** のひな形もある |
| `docs/issue-workflow/README.md` | Issue 処理の順序（before → 分岐 → after）、振り返り |
| `docs/issue-workflow/registration.md` | Issue 登録の順序、内容の復唱（play-back）、下書き点検、エピックとサブ Issue のひな形 |
| `docs/issue-workflow/glossary.md` | 用語集：項目の形式、載せないもの、登録で用語を尋ねて書き込む時点 |
| `docs/issue-workflow/decision-records.md` | 決定記録：いつ残すか、書式、依頼が以前の決定と食い違うときにすること |
| `docs/issue-workflow/brainstorming.md` | before 6：Issue に書かれた内容のまま実施できるかの確認 |
| `docs/issue-workflow/categories.md` | 七つの Issue カテゴリの段階 |
| `docs/issue-workflow/code-rules.md` | コードのルール：Issue が新しく書く、または変えるコードが従う九つの原則。"Code rules" 設定の既定値 |
| `docs/issue-workflow/code-review.md` | 終わった変更の独立レビュー、検証、反映、その後に変わったところの確認 |
| `docs/issue-workflow/structure-review.md` | 構造点検の順序、候補を探す基準、報告書のひな形 |
| `docs/diagrams/` | 処理、登録、構造点検の流れ図（Mermaid。GitHub と多くの Markdown エディタで描画される） |
| `work_history/README.md` | 記録ファイルの形式、カテゴリコード、間違い帳（`mistakes.md`）の形式 |
| `scripts/project-status.sh` | GitHub プロジェクトに状態と日付を入れるスクリプト。プロジェクトは `CLAUDE.md` の設定 "GitHub project" から読む |
| `scripts/work_history.sh` | 記録ファイルを作り、履歴、中断、再開、ヘッダの欄を書き込み、記録にハングルがないか検査するスクリプト |
| `scripts/issue-graph.sh` | エピックのサブ Issue とブロック関係を、一緒に始められるグループとともに HTML の図に描き、登録で順序を確認させるスクリプト |
| `scripts/tests/` | `work_history.sh`、`issue-graph.sh`、`project-status.sh` のテスト（`scripts/tests/work_history.test.sh`、`scripts/tests/issue-graph.test.sh`、`scripts/tests/project-status.test.sh`）。コピーしなくてよい |
| `.claude/skills/issue/`, `.claude/skills/issue-new/`, `.claude/skills/structure/` | `/issue`、`/issue-new`、`/structure` コマンド |
| `README.ko.md`, `README.zh.md`, `README.ja.md`, `README.la.md` | この README の韓国語、中国語、日本語、ラテン語版。コピーしなくてよい |
| `CLAUDE.md`、`work_history/` の Issue 記録と `mistakes.md` | このテンプレートリポジトリ自身の設定、記録、間違い帳。コピーしない |

## インストール

1. **コピーする。** 下のコマンドで `docs`、`scripts`、`.claude`、`CLAUDE-snippet.md` と `work_history/README.md` をリポジトリのルートにコピーする（`.claude` は隠しフォルダなので一緒にコピーされたか確認する）。このリポジトリの `CLAUDE.md`、`work_history/` の Issue 記録、間違い帳（`mistakes.md`）はコピーしない。

   ```bash
   cp -R <this folder>/{docs,scripts,.claude,CLAUDE-snippet.md} <repository>/
   mkdir -p <repository>/work_history && cp <this folder>/work_history/README.md <repository>/work_history/
   chmod +x <repository>/scripts/project-status.sh <repository>/scripts/work_history.sh <repository>/scripts/issue-graph.sh
   ```

   スキル `/issue`、`/issue-new`、`/structure` は `allowed-tools` でワークフローが実行する `git`、`gh`、`scripts/` のコマンドだけを許可するので、コミット、プッシュ、PR で権限を聞かれない。"Worktree setup" と "Run and check" 設定のコマンドはプロジェクトごとに違うので含めていない。必要ならリポジトリ自身の権限設定で許可する。スキルの権限は次のメッセージを送ると終わるので、止まったところにはコマンドの後に返事を付けて答える：`/issue <番号> <返事>`（フィードバック、質問の答え、マージの承認）、確認した下書きを登録するときは `/issue-new publish`、サブ Issue の順序を確認または変更するときは `/issue-new order <返事>`、構造点検に答えるときは `/structure <返事>`。

2. **`CLAUDE.md` で取り込む。** リポジトリの `CLAUDE.md` に `@CLAUDE-snippet.md` の一行を入れてルールを取り込む。そして `CLAUDE-snippet.md` の "Issue workflow settings" 節を `CLAUDE.md` に移し、表の `<...>` を埋める（節の見出しはそのまま）。ワークフロー文書はプロジェクトごとに違う値をすべてこの表から読むので、ほかの文書は直さなくてよい。ルールを貼り付けずに取り込むので、テンプレートを更新しても `CLAUDE.md` を合わせ直す必要はない。取り込んだスニペットの行数も `CLAUDE.md` の分量の目標（`@` で取り込むものと `paths` のない `.claude/rules/` のファイルをすべて合わせて 200 行以下。`CLAUDE-snippet.md` の "CLAUDE.md size" を参照）に数える。

   ```markdown
   @CLAUDE-snippet.md

   ### Issue workflow settings

   The workflow documents read every value that differs per project from this table. The same table in the imported snippet is a placeholder.

   | Item | Value |
   |---|---|
   | Default branch | `main` |
   | ... | ... |
   ```

3. **GitHub プロジェクトを作る。** プロジェクトをひとつ作り、日付フィールドを四つ追加してリポジトリにリンクする。状態フィールド（`Status`：Todo、In Progress、Done）は新しいプロジェクトに最初からある。

   ```bash
   gh auth refresh -s project
   gh project create --owner <owner> --title "<project name>"
   for name in "Start date" "Target date" "Actual start" "Actual finish"; do
     gh project field-create <project number> --owner <owner> --name "$name" --data-type DATE
   done
   gh project link <project number> --owner <owner> --repo <owner>/<repository>
   ```

   次に `CLAUDE.md` の設定 "GitHub project" にプロジェクトの URL を書く：`https://github.com/users/<owner>/projects/<number>`、組織のプロジェクトなら `https://github.com/orgs/<owner>/projects/<number>`。`scripts/project-status.sh` はプロジェクトをここから読む：リポジトリのルートにある `CLAUDE.md`（`CLAUDE.md` が取り込むファイルは読まない）の、プロジェクトの URL がある最初の "GitHub project" 行を使う。だからプロジェクトはほかの場所には書かない。そういう行がなければ、設定が `none` のときも、スクリプトは GitHub を呼ぶ前に終了コード 2 で止まり、設定に何を書くかを知らせる。カンバン（状態でグループ化）、WBS（ロードマップ表示：`Start date` · `Target date`）、ダッシュボード（インサイト）の画面は GitHub の Web でビューを追加して作る。

4. **確認する。** 任意の Issue で `scripts/project-status.sh <number> todo 2026-01-01 2026-01-02` を実行し、プロジェクトに入るか確かめる。

## 更新

すでにインストールしたリポジトリにこのテンプレートの変更を取り込む。

1. インストール手順 1 のコピーコマンドをもう一度実行する。`docs`、`scripts`、`.claude`、`CLAUDE-snippet.md`、`work_history/README.md` が新しくなる。`CLAUDE.md`、`work_history/` の Issue 記録、間違い帳（`mistakes.md`）には触れない。
2. 更新のあとに GitHub プロジェクトについて埋め直すものはない：`scripts/project-status.sh` の先頭に埋める値はなくなり、スクリプトはインストール手順 3 のとおり設定 "GitHub project" からプロジェクトを読む。所有者と番号をそこに埋めていた頃にインストールしたリポジトリは、設定にプロジェクトの URL が書かれているかを一度確かめ、ほかのものが書かれていれば URL を書く。GitHub プロジェクトを使わないならこの手順を飛ばす。日付フィールドを以前の韓国語の名前（[README.ko.md](README.ko.md) を参照）で作ったプロジェクトは、GitHub の Web のプロジェクト設定で、それぞれ `Start date`、`Target date`、`Actual start`、`Actual finish` に名前を変える。変えないと、スクリプトは見つからなかったフィールドとプロジェクトのフィールド一覧を知らせ、Issue をプロジェクトに入れる前に止まる。`Status` の選択肢（Todo、In Progress、Done）がないときも同じ。
3. `git diff CLAUDE-snippet.md` で "Issue workflow settings" 表に新しい項目ができたか確認する。できていれば `CLAUDE.md` の表にその項目を足して埋める（例：`Worktree setup`：新しい worktree を準備するコマンド。項目がなければ `none` として読む。`Decision records`：決定記録を置くフォルダー。項目がなければ `none` として読む。`Diagram tool`：登録でサブ Issue の順序を描くツール。スクリプト自身の HTML を使うなら `none`）。表にまだ以前の韓国語の項目名があれば、スニペットの英語名（Default branch, Read first, Glossary, Unconfirmed facts, Run and check, Review server, Code rules, User-only decisions, Riskiest failure, Irreversible actions, Structure review scope, GitHub project, Milestones, Gates, Code review tools）に変え、「なし」を表す以前の書き方は `none` にする。"Code rules" の行は新しい項目ではないが、既定値が `docs/issue-workflow/code-rules.md` を指すようになった。以前にインストールしたリポジトリは、"Code rules" 設定に自分のルールと並べてこの文書を足す。自分のルールが優先する。
4. スニペットを `CLAUDE.md` に貼り付けてインストールしたリポジトリは、一度だけ変更する：貼り付けたルールを消し、`@CLAUDE-snippet.md` の一行を入れる。埋めた設定表は残す。

## 使わなくてもよいもの

- **GitHub プロジェクト**：設定表の "GitHub project" を `none` にすると、`project-status.sh` を呼ぶ段階を飛ばす。
- **マイルストーン**：設定表の "Milestones" を `none` にすると、マイルストーンを付けない。
- **追加のレビューツール**：設定表の "Code review tools" に書いたツールだけを使う。既定は Claude Code のサブエージェントひとつ。

## 必要なもの

- `gh` 2.80 以上（`--parent`、`--blocked-by`、`blockedBy` フィールドを使う）、`jq`、`git`
- `gh auth` の `project` スコープ（"GitHub project" を `none` にするなら不要）
- `bash`、`awk`、`date`（macOS と Linux に最初からある）

リポジトリの言語やフレームワークとは関係ない。スクリプトはシェルと上のコマンドだけを使うので、どの言語のリポジトリにコピーしても同じように動く。このテンプレートに加えるツールも、特定の言語のランタイムに依存しない。
