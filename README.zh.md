# Issue Harness

[English](README.md) | [한국어](README.ko.md) | **中文** | [日本語](README.ja.md) | [Latina](README.la.md)

> **面向 Claude Code 的议题驱动开发工具集（harness）。**
> 它把每个议题从登记、实现、评审、合并到回顾，都绑定在固定的流程上。可以复制到任何语言的仓库中使用。

即使是同一个模型，使用这套 harness 后每次都会以相同的方式工作，所做的一切都会留下记录。

- **人只在固定的地方做决定**：登记时回答复述中的问题，确认子议题列表、草稿和议题顺序；处理时回答只有用户能决定的问题、复现缺陷、完成确认、PR 评审；结构检查时确认推荐的候选项。其余部分由 harness 继续推进。
- **每一步都有记录**：每个议题在 `work_history/` 中有一个文件，记录做了什么、依据和暂停的时间。中断后可以接着做。难以撤销的决定会连同理由单独写成一份简短的决策记录，术语写入术语表，之后的议题和结构检查都遵循这两者。
- **完成的工作由另一个智能体评审，评审也要核实**：在 PR 之前，由没有参与该变更的智能体（agent）评审代码和文档。只采纳确认属实的意见，新增的测试要确认它确实可能失败，评审之后的改动会再检查一次。
- **真实运行**：依赖外部的功能（如 AI 或外部服务）在 PR 之前真实运行并检查结果。提交 PR 供评审时，会说明界面是否变化以及如何查看。"更快"、"更小"这类数值目标，先建立测量方法，并保留用同一方法测得的前后数值。重构会记录前后的测试结果并说明差异的原因，因此不会漏掉失败或消失的测试。
- **harness 会自我改进**：每个议题结束后通过回顾改进工作环境，每个里程碑结束时通过结构检查整理代码结构。智能体（agent）犯的错误记入错题本，用来观察是否重复出现。回顾一次就把发生过的事全部过一遍，只展示另一个智能体未能驳倒的提案，处理这些提案的议题不再提出新提案。
- **与语言无关**：只有 Markdown 文档和 shell 脚本。各项目不同的值都填在一张设置表里。

文档、脚本、议题、PR 和记录都是英文（`docs/` 也是英文）。完整的韩语模板保存在 [`ko` 分支](https://github.com/timonPark/issue-harness/tree/ko)，每次变更先进入英文版（`main`），再把其韩语版本应用到 `ko`。

## 命令

- `/issue-new <情况或文件>`：把请求拆成一个 **Epic** 和若干 **子议题**，登记到 GitHub。您已经接受的回顾提案会一并登记，不在列表确认、用户确认和顺序确认处停下；如果登记时修改了文档，则仍需用户确认。
- `/issue <编号>`：按 **before → 分类处理 → after** 的顺序处理一个子议题。在仓库旁为该议题创建独立的 worktree 和分支、实现、评审、提交 PR、合并并回顾。
- `/structure`：通读全部代码，找出 **可以加深的候选项**，以报告形式展示。不修改代码。里程碑结束时也会一并运行。

进度按议题记录在 `work_history/` 的一个记录文件中（用 `scripts/work_history.sh` 创建和修改），状态和日期写入 GitHub 项目（看板、WBS、仪表盘）。

## 工作流

### 议题登记：`/issue-new`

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

### 议题处理：`/issue <编号>`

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

停下来等待用户的地方有五处：头脑风暴中出现只有用户能决定的事项时、`FIX` 的缺陷复现（用测试复现的议题除外）、在真实环境中执行不可逆操作之前（`FEAT` 的实际检查、`DATA` 的补丁）、`DATA` 和 `RESEARCH` 的完成确认（以及用户亲自操作过的 `CHORE`），以及 PR 评审。其余部分继续推进。

| 分类代码 | 议题分类 |
|---|---|
| `FEAT` | 功能开发 |
| `FIX` | 缺陷修复 |
| `REFACTOR` | 重构与改进 |
| `DATA` | 数据修补 |
| `DOCS` | 文档编写 |
| `CHORE` | 环境与设置 |
| `RESEARCH` | 调研 |

### 结构检查：`/structure`

```mermaid
flowchart LR
  S1["Read<br/>whole code and git log,<br/>glossary, decision records"] --> S2["Find candidates"] --> S3["Filter<br/>deletion test · strength"] --> S4["Report"] --> S5{{"Confirm the recommendation"}}
  S5 -->|do| S6{{"Shape<br/>conversation"}} --> S7["Register issues<br/>REFACTOR"]
  S5 -.->|none| S7D["Commit recorded<br/>rejections (if any)"] --> S8(["End"])

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class S5,S6 wait
```

登记的 `REFACTOR` 议题在下一个里程碑开始前处理。

每一步做什么、何时算完成，见 [docs/issue-workflow/README.md](docs/issue-workflow/README.md)、[registration.md](docs/issue-workflow/registration.md) 和 [structure-review.md](docs/issue-workflow/structure-review.md)；包含停止点和回退路径的详细图在 [docs/diagrams/](docs/diagrams/)（均为英文）。

## 包含的内容

| 路径 | 内容 |
|---|---|
| `CLAUDE-snippet.md` | 仓库的 `CLAUDE.md` 用 `@CLAUDE-snippet.md` 引入的规则。也包含 **项目设置表** 的模板 |
| `docs/issue-workflow/README.md` | 议题处理顺序（before → 分类处理 → after）、回顾 |
| `docs/issue-workflow/registration.md` | 议题登记顺序、复述、草稿检查、Epic 与子议题模板 |
| `docs/issue-workflow/glossary.md` | 术语表：条目格式、不收录的内容、登记时何时询问并写入术语 |
| `docs/issue-workflow/decision-records.md` | 决策记录：何时记录、格式，以及请求与以前的决定冲突时的处理 |
| `docs/issue-workflow/brainstorming.md` | before 第 6 步：检查议题能否按所写内容进行 |
| `docs/issue-workflow/categories.md` | 七种议题分类的步骤 |
| `docs/issue-workflow/code-rules.md` | 代码规则：议题新写或修改的代码遵循的九条原则。"Code rules" 设置的默认值 |
| `docs/issue-workflow/code-review.md` | 对完成的变更进行独立评审、核实、采纳，以及检查之后的改动 |
| `docs/issue-workflow/structure-review.md` | 结构检查顺序、寻找候选项的标准、报告模板 |
| `docs/diagrams/` | 处理、登记、结构检查的流程图（Mermaid，GitHub 和大多数 Markdown 编辑器都能渲染） |
| `work_history/README.md` | 记录文件格式、分类代码，以及错题本（`mistakes.md`）的格式 |
| `scripts/project-status.sh` | 把状态和日期写入 GitHub 项目的脚本。项目从 `CLAUDE.md` 的 "GitHub project" 设置中读取 |
| `scripts/work_history.sh` | 创建记录文件并写入历史、暂停、恢复和表头单元格，并检查记录中是否有韩文的脚本 |
| `scripts/issue-graph.sh` | 把史诗的子议题及其阻塞关系连同可以一起开始的分组画成 HTML 图，供登记时确认顺序的脚本 |
| `scripts/tests/` | `work_history.sh`、`issue-graph.sh` 和 `project-status.sh` 的测试（`scripts/tests/work_history.test.sh`、`scripts/tests/issue-graph.test.sh`、`scripts/tests/project-status.test.sh`）。不必复制 |
| `.claude/skills/issue/`, `.claude/skills/issue-new/`, `.claude/skills/structure/` | `/issue`、`/issue-new`、`/structure` 命令 |
| `README.ko.md`, `README.zh.md`, `README.ja.md`, `README.la.md` | 本 README 的韩语、中文、日语和拉丁语版本。不必复制 |
| `CLAUDE.md`, `work_history/` 中的议题记录和 `mistakes.md` | 本模板仓库自身的设置、记录和错题本。不复制 |

## 安装

1. **复制。** 用下面的命令把 `docs`、`scripts`、`.claude`、`CLAUDE-snippet.md` 和 `work_history/README.md` 复制到仓库根目录（`.claude` 是隐藏文件夹，请确认也被复制）。不要复制本仓库的 `CLAUDE.md`、`work_history/` 中的议题记录和错题本（`mistakes.md`）。

   ```bash
   cp -R <this folder>/{docs,scripts,.claude,CLAUDE-snippet.md} <repository>/
   mkdir -p <repository>/work_history && cp <this folder>/work_history/README.md <repository>/work_history/
   chmod +x <repository>/scripts/project-status.sh <repository>/scripts/work_history.sh <repository>/scripts/issue-graph.sh
   ```

   技能 `/issue`、`/issue-new` 和 `/structure` 通过 `allowed-tools` 只允许工作流运行的 `git`、`gh` 和 `scripts/` 命令，所以提交、推送和 PR 不会请求权限。"Worktree setup" 和 "Run and check" 设置中的命令因项目而异，没有包含在内；需要时请在仓库自己的权限设置中允许。技能的权限在你发送下一条消息时结束，所以在停下的地方，请在命令后面附上回复：`/issue <编号> <回复>`（反馈、问题的回答或合并批准），注册已确认的草稿时用 `/issue-new publish`，确认或修改子议题顺序时用 `/issue-new order <回复>`，回复结构检查时用 `/structure <回复>`。

2. **在 `CLAUDE.md` 中引入。** 在仓库的 `CLAUDE.md` 中加入一行 `@CLAUDE-snippet.md` 以引入规则。然后把 `CLAUDE-snippet.md` 的 "Issue workflow settings" 一节移到 `CLAUDE.md`，填写表中的 `<...>`（节标题保持不变）。工作流文档从这张表读取所有因项目而异的值，所以不必修改其他文档。由于规则是引入而不是粘贴的，更新模板时不需要重新同步 `CLAUDE.md`。引入的片段的行数也计入 `CLAUDE.md` 的篇幅目标（连同所有 `@` 引入的文件和所有没有 `paths` 的 `.claude/rules/` 文件合计不超过 200 行，见 `CLAUDE-snippet.md` 的 "CLAUDE.md size"）。

   ```markdown
   @CLAUDE-snippet.md

   ### Issue workflow settings

   The workflow documents read every value that differs per project from this table. The same table in the imported snippet is a placeholder.

   | Item | Value |
   |---|---|
   | Default branch | `main` |
   | ... | ... |
   ```

3. **创建 GitHub 项目。** 创建一个项目，添加四个日期字段，并关联到仓库。状态字段（`Status`：Todo、In Progress、Done）在新项目中默认存在。

   ```bash
   gh auth refresh -s project
   gh project create --owner <owner> --title "<project name>"
   for name in "Start date" "Target date" "Actual start" "Actual finish"; do
     gh project field-create <project number> --owner <owner> --name "$name" --data-type DATE
   done
   gh project link <project number> --owner <owner> --repo <owner>/<repository>
   ```

   然后把项目的网址写入 `CLAUDE.md` 的 "GitHub project" 设置：`https://github.com/users/<owner>/projects/<number>`，组织的项目则为 `https://github.com/orgs/<owner>/projects/<number>`。`scripts/project-status.sh` 从这里读取项目：使用仓库根目录的 `CLAUDE.md` 中（不读取它引入的文件）第一个含有项目网址的 "GitHub project" 行，所以项目不写在别处。没有这样的行时（设置为 `none` 时也一样），脚本会在调用 GitHub 之前以退出码 2 停止，并说明该设置应填写什么。看板（按状态分组）、WBS（路线图视图：`Start date` · `Target date`）和仪表盘（洞察）视图在 GitHub 网页上添加。

4. **确认。** 对任意一个议题运行 `scripts/project-status.sh <number> todo 2026-01-01 2026-01-02`，看它是否进入项目。

## 更新

把本模板的变更带入已经安装过的仓库。

1. 再次运行安装第 1 步的复制命令。`docs`、`scripts`、`.claude`、`CLAUDE-snippet.md` 和 `work_history/README.md` 会被替换。`CLAUDE.md`、`work_history/` 中的议题记录和错题本（`mistakes.md`）不受影响。
2. 更新之后，关于 GitHub 项目不需要再填写任何内容：`scripts/project-status.sh` 顶部不再有需要填写的值，脚本按安装第 3 步所述从 "GitHub project" 设置读取项目。在所有者和编号还填写在那里的时期安装的仓库，请确认一次该设置中写的是项目的网址；如果写的是别的内容，就把网址写进去。不使用 GitHub 项目则跳过这一步。如果项目的日期字段是用早期的韩语名称（见 [README.ko.md](README.ko.md)）创建的，请在 GitHub 网页的项目设置中把它们分别改名为 `Start date`、`Target date`、`Actual start` 和 `Actual finish`。不改的话，脚本会列出找不到的字段和项目现有的字段，并在把议题加入项目之前停止。缺少 `Status` 选项（Todo、In Progress、Done）时也一样。
3. 用 `git diff CLAUDE-snippet.md` 查看 "Issue workflow settings" 表是否有新条目。如有，把它们加到 `CLAUDE.md` 的表中并填写（例如 `Worktree setup`：准备新 worktree 的命令，缺少该条目时按 `none` 处理；`Decision records`：存放决策记录的文件夹，缺少该条目时按 `none` 处理；`Diagram tool`：登记时画子议题顺序的工具，直接使用脚本自带的 HTML 则写 `none`）。如果你的表中仍是早期的韩语条目名，请改为片段中的英文名（Default branch, Read first, Glossary, Unconfirmed facts, Run and check, Review server, Code rules, User-only decisions, Riskiest failure, Irreversible actions, Structure review scope, GitHub project, Milestones, Gates, Code review tools），并把表示"无"的旧写法改为 `none`。"Code rules" 行不是新条目，但其默认值现在指向 `docs/issue-workflow/code-rules.md`：以前安装的仓库要把这份文档加到自己的 "Code rules" 设置中，与仓库自己的规则并列，仓库自己的规则优先。
4. 以把片段粘贴进 `CLAUDE.md` 的方式安装的仓库，只需修改一次：删除粘贴的规则，加入一行 `@CLAUDE-snippet.md`。保留已填写的设置表。

## 可以不用的部分

- **GitHub 项目**：把设置表中的 "GitHub project" 设为 `none`，就会跳过调用 `project-status.sh` 的步骤。
- **里程碑**：把设置表中的 "Milestones" 设为 `none`，就不会附加里程碑。
- **更多评审工具**：只使用设置表 "Code review tools" 中列出的工具。默认是一个 Claude Code 子智能体（subagent）。

## 要求

- `gh` 2.80 或更高版本（使用 `--parent`、`--blocked-by` 和 `blockedBy` 字段）、`jq`、`git`
- `gh auth` 中的 `project` 权限范围（若 "GitHub project" 设为 `none` 则不需要）
- `bash`、`awk`、`date`（macOS 和 Linux 默认自带）

与仓库的语言或框架无关。脚本只使用 shell 和上述命令，复制到任何语言的仓库中都以同样方式运行。加入本模板的工具也不依赖特定语言的运行时。
