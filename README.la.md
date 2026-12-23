# Issue Harness

[English](README.md) | [한국어](README.ko.md) | [中文](README.zh.md) | [日本語](README.ja.md) | **Latina**

> **Instrumentum (harness) ad opus per quaestiones (issues) gerendum, pro Claude Code paratum.**
> Unamquamque quaestionem certo ordine tractat: ab inscriptione per effectionem, recensionem (review), coniunctionem (merge) usque ad retrospectionem. In quodvis repositorium (repository) cuiusvis linguae transcribi potest.

Etiam idem modulus (model), hoc instrumento indutus, semper eodem modo laborat, et omnia quae facit in actis manent.

- **Homines tantum certis locis decernunt**: in inscriptione quaestionibus repetitionis (play-back) respondent, indicem subquaestionum, adumbrationes (drafts) et ordinem quaestionum confirmant; in tractatione quaestionibus respondent quas solus usor (user) decernere potest, vitium (bug) iterant, perfectionem et petitionem (PR) probant; in recognitione structurae candidatos commendatos confirmant. Cetera instrumentum ipsum persequitur.
- **Omnis gradus in acta refertur**: cuique quaestioni unus fasciculus (file) in `work_history/` est, ubi quid factum sit, qua ratione, et quando opus intermissum sit, accumulantur. Interruptum opus inde resumitur. Decretum quod difficile revocatur brevi commentario proprio cum ratione servatur, vocabula in glossarium referuntur, et quaestiones recognitionesque structurae posteriores utrumque sequuntur.
- **Opus perfectum ab alio recensetur, et recensio ipsa probatur**: ante petitionem (PR) agens (agent) qui mutationem non fecit et codicem et documenta recenset. Monita tantum adhibentur si vera esse comprobata sunt, probationes (tests) additae examinantur num re vera deficere possint, et quae post recensionem mutata sunt iterum inspiciuntur.
- **Res vere exercentur**: functiones quae ab externis pendent, ut machina (AI) vel servitia externa, ante petitionem (PR) vere exercentur et eventus inspiciuntur. Cum petitio probanda offertur, dicitur num aspectus (screen) mutatus sit et quomodo videri possit. Proposita numeralia, ut "celerius" vel "minus", a modo metiendi incipiunt, et valores ante et post eodem modo mensi servantur. In refectione eventus probationum ante et post notantur et omnis differentia explicatur, ne probationes fractae vel amissae lateant.
- **Instrumentum se ipsum emendat**: post quamque quaestionem retrospectio ambitum laboris corrigit, et ad quemque terminum (milestone) recognitio structurae codicem componit. Errata agentis (agent) in librum erratorum referuntur, ut videatur num redeant. Retrospectio omnia quae acciderunt semel percurrit, ea tantum proposita ostendit quae alius agens refellere non potuit, et quaestio quae ea tractat nulla nova proponit.
- **A lingua non pendet**: tantum documenta Markdown et scripta testae (shell). Valores qui per opera differunt in una tabula praeceptorum (settings) scribuntur.

Documenta, scripta, quaestiones, petitiones et acta Anglice scripta sunt (etiam `docs/`). Exemplar Coreanum totum in [ramo `ko`](https://github.com/timonPark/issue-harness/tree/ko) servatur; quaeque mutatio primum in editionem Anglicam (`main`) infertur, deinde eius versio Coreana in `ko` adhibetur.

## Mandata

- `/issue-new <res vel fasciculus>`: postulatum in unam **epicam (epic)** et eius **subquaestiones** dividit et in GitHub inscribit. Proposita retrospectionis iam accepta una inscribuntur, neque ad confirmationem indicis, usoris (user) vel ordinis consistitur; confirmatio usoris manet, si inscriptio documenta mutavit.
- `/issue <numerus>`: unam subquaestionem ordine **before → divisio (branch) → after** tractat. Ramum (branch) in suo arbore operis (worktree) iuxta repositorium creat, efficit, recenset, petitionem (PR) mittit, coniungit (merge) et retrospicit.
- `/structure`: totum codicem perlegit, **candidatos altius faciendos** invenit et in relatione ostendit. Codicem non mutat. Etiam in fine cuiusque termini (milestone) exercetur.

Progressus in uno fasciculo actorum per quaestionem in `work_history/` accumulatur (per `scripts/work_history.sh` creato et mutato), et status diesque in opus (project) GitHub inferuntur (tabula, WBS, tabula summaria).

## Ordo operis

### Inscriptio quaestionum: `/issue-new`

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

### Tractatio quaestionum: `/issue <numerus>`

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

Quinque loca sunt ubi opus consistit et usorem exspectat: cum in cogitatione libera (brainstorming) aliquid apparet quod solus usor decernere potest, iteratio vitii in `FIX` (nisi quaestio vitium probatione iterat), antequam actio irrevocabilis in ambitu vero fit (probatio vera in `FEAT`, emendatio datorum in `DATA`), probatio perfectionis in `DATA` et `RESEARCH` (etiam in `CHORE` si usor ipse aliquid egit), et probatio petitionis (PR). Cetera sine intermissione procedunt.

| Nota generis | Genus quaestionis |
|---|---|
| `FEAT` | Nova functio (feature) |
| `FIX` | Correctio vitii |
| `REFACTOR` | Refectio et emendatio |
| `DATA` | Correctio datorum |
| `DOCS` | Documenta scribenda |
| `CHORE` | Ambitus et praecepta |
| `RESEARCH` | Investigatio |

### Recognitio structurae: `/structure`

```mermaid
flowchart LR
  S1["Read<br/>whole code and git log,<br/>glossary, decision records"] --> S2["Find candidates"] --> S3["Filter<br/>deletion test · strength"] --> S4["Report"] --> S5{{"Confirm the recommendation"}}
  S5 -->|do| S6{{"Shape<br/>conversation"}} --> S7["Register issues<br/>REFACTOR"]
  S5 -.->|none| S7D["Commit recorded<br/>rejections (if any)"] --> S8(["End"])

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class S5,S6 wait
```

Quaestiones `REFACTOR` inscriptae tractantur antequam proximus terminus incipit.

Quid quisque gradus faciat et quando perfectus sit, in [docs/issue-workflow/README.md](docs/issue-workflow/README.md), [registration.md](docs/issue-workflow/registration.md) et [structure-review.md](docs/issue-workflow/structure-review.md) invenitur; figurae accuratiores, cum locis consistendi et viis redeundi, in [docs/diagrams/](docs/diagrams/) sunt (omnia Anglice).

## Quae insunt

| Via | Contentum |
|---|---|
| `CLAUDE-snippet.md` | Regulae quas `CLAUDE.md` repositorii per `@CLAUDE-snippet.md` importat. Continet etiam formam **tabulae praeceptorum operis** |
| `docs/issue-workflow/README.md` | Ordo tractationis (before → divisio → after), retrospectio |
| `docs/issue-workflow/registration.md` | Ordo inscriptionis, repetitio (play-back), recognitio adumbrationum, formae epicae et subquaestionum |
| `docs/issue-workflow/glossary.md` | Glossarium: forma vocis, quae non recipiantur, quando in inscriptione de vocabulo quaeratur et quando scribatur |
| `docs/issue-workflow/decision-records.md` | Commentarii decretorum: quando decretum scribatur, forma, et quid fiat cum petitio decreto priori adversatur |
| `docs/issue-workflow/brainstorming.md` | before 6: probatio num quaestio sicut scripta est geri possit |
| `docs/issue-workflow/categories.md` | Gradus septem generum quaestionum |
| `docs/issue-workflow/code-rules.md` | Regulae codicis: novem principia codicis quem quaestio scribit vel mutat. Valor praedefinitus capitis "Code rules" |
| `docs/issue-workflow/code-review.md` | Recensio mutationis perfectae ab alio facta, probatio, adhibitio, inspectio eorum quae postea mutata sunt |
| `docs/issue-workflow/structure-review.md` | Ordo recognitionis structurae, regulae inveniendi candidatos, forma relationis |
| `docs/diagrams/` | Figurae fluxus tractationis, inscriptionis, recognitionis (Mermaid; a GitHub et plerisque editoribus Markdown redduntur) |
| `work_history/README.md` | Forma fasciculorum actorum, notae generum, et forma libri erratorum (`mistakes.md`) |
| `scripts/project-status.sh` | Scriptum quod statum et dies in opus (project) GitHub infert. Opus ex capite "GitHub project" in `CLAUDE.md` legit |
| `scripts/work_history.sh` | Scriptum quod fasciculos actorum creat et historiam, intermissiones, resumptiones et cellas capitis scribit, et acta litteris Coreanis inspicit |
| `scripts/issue-graph.sh` | Scriptum quod subquaestiones epicae (epic) et impedimenta (blockers) earum cum gregibus simul incipiendis in figura HTML pingit, ut ordo in inscriptione confirmetur |
| `scripts/tests/` | Probationes (tests) `work_history.sh`, `issue-graph.sh` et `project-status.sh` (`scripts/tests/work_history.test.sh`, `scripts/tests/issue-graph.test.sh`, `scripts/tests/project-status.test.sh`). Transcribere non necesse est |
| `.claude/skills/issue/`, `.claude/skills/issue-new/`, `.claude/skills/structure/` | Mandata `/issue`, `/issue-new`, `/structure` |
| `README.ko.md`, `README.zh.md`, `README.ja.md`, `README.la.md` | Hoc README Coreane, Sinice, Iaponice et Latine. Transcribere non necesse est |
| `CLAUDE.md`, acta quaestionum et `mistakes.md` in `work_history/` | Praecepta, acta et liber erratorum ipsius huius repositorii exemplaris. Non transcribuntur |

## Institutio

1. **Transcribe.** Mandatis infra positis `docs`, `scripts`, `.claude`, `CLAUDE-snippet.md` et `work_history/README.md` in radicem repositorii transcribe (`.claude` directorium (folder) occultum est; confirma id quoque transcriptum esse). Noli transcribere `CLAUDE.md` huius repositorii, acta quaestionum in `work_history/`, neque librum erratorum (`mistakes.md`).

   ```bash
   cp -R <this folder>/{docs,scripts,.claude,CLAUDE-snippet.md} <repository>/
   mkdir -p <repository>/work_history && cp <this folder>/work_history/README.md <repository>/work_history/
   chmod +x <repository>/scripts/project-status.sh <repository>/scripts/work_history.sh <repository>/scripts/issue-graph.sh
   ```

   Artes (skills) `/issue`, `/issue-new` et `/structure` per `allowed-tools` sola mandata `git`, `gh` et `scripts/` permittunt quae ordo exsequitur, itaque commissiones, pulsus (push) et PR licentiam non rogant. Mandata optionum "Worktree setup" et "Run and check" per opera differunt nec includuntur; si vis, ea in propriis licentiae optionibus repositorii permitte. Licentia artis finitur cum nuntium proximum mittis, itaque ad moram responde mandato cum responso tuo post id: `/issue <numerum> <responsum>` (sententia, responsum quaestionis, aut assensus ad coniungendum (merge)), `/issue-new publish` ut schemata confirmata inscribantur, `/issue-new order <responsum>` ut ordo subquaestionum confirmetur aut mutetur, et `/structure <responsum>` ut recognitioni structurae respondeas.

2. **Ex `CLAUDE.md` importa.** In `CLAUDE.md` repositorii lineam `@CLAUDE-snippet.md` adde ut regulae importentur. Deinde sectionem "Issue workflow settings" ex `CLAUDE-snippet.md` in `CLAUDE.md` transfer et `<...>` in tabula imple (titulum sectionis serva). Documenta ordinis omnes valores per opera differentes ex hac tabula legunt, itaque alia documenta mutanda non sunt. Quia regulae importantur, non inseruntur, `CLAUDE.md` iterum componere non oportet cum exemplar renovatur. Lineae fragmenti importati in finem magnitudinis `CLAUDE.md` numerantur (200 lineae aut pauciores, omnibus importationibus `@` et omnibus fasciculis `.claude/rules/` sine `paths` simul numeratis; vide "CLAUDE.md size" in `CLAUDE-snippet.md`).

   ```markdown
   @CLAUDE-snippet.md

   ### Issue workflow settings

   The workflow documents read every value that differs per project from this table. The same table in the imported snippet is a placeholder.

   | Item | Value |
   |---|---|
   | Default branch | `main` |
   | ... | ... |
   ```

3. **Opus (project) GitHub crea.** Unum opus crea, quattuor campos dierum adde et cum repositorio coniunge. Campus status (`Status`: Todo, In Progress, Done) in novo opere iam adest.

   ```bash
   gh auth refresh -s project
   gh project create --owner <owner> --title "<project name>"
   for name in "Start date" "Target date" "Actual start" "Actual finish"; do
     gh project field-create <project number> --owner <owner> --name "$name" --data-type DATE
   done
   gh project link <project number> --owner <owner> --repo <owner>/<repository>
   ```

   Deinde inscriptionem (url) operis in capite "GitHub project" tabulae praeceptorum in `CLAUDE.md` scribe: `https://github.com/users/<owner>/projects/<number>`, vel `https://github.com/orgs/<owner>/projects/<number>` si opus consociationis (organization) est. `scripts/project-status.sh` opus inde legit: ex `CLAUDE.md` in radice repositorii (non ex fasciculis quos `CLAUDE.md` importat) primam lineam "GitHub project" quae inscriptionem operis habet adhibet, itaque opus nusquam alibi scribitur. Si talis linea deest, etiam cum caput `none` est, scriptum antequam GitHub vocet cum codice exitus 2 consistit et dicit quid in capite scribendum sit. Aspectus tabulae (per statum digestae), WBS (conspectus consilii temporalis (roadmap): `Start date` · `Target date`) et tabulae summariae (insights) in pagina GitHub adduntur.

4. **Proba.** In quavis quaestione `scripts/project-status.sh <number> todo 2026-01-01 2026-01-02` exerce et vide num in opus intret.

## Renovatio

Mutationes huius exemplaris in repositorium iam institutum infer.

1. Mandata transcriptionis gradus primi institutionis iterum exerce. `docs`, `scripts`, `.claude`, `CLAUDE-snippet.md` et `work_history/README.md` renovantur. `CLAUDE.md`, acta quaestionum in `work_history/` et liber erratorum (`mistakes.md`) non tanguntur.
2. Post renovationem nihil de opere GitHub iterum implendum est: valores in capite `scripts/project-status.sh` implendi sublati sunt, et scriptum opus ex capite "GitHub project" legit, ut in gradu tertio institutionis. Si repositorium tum institutum est cum possessor et numerus ibi implebantur, semel inspice num caput inscriptionem (url) operis teneat, et si aliud tenet, inscriptionem ibi scribe. Praetermitte hunc gradum si opere GitHub non uteris. Si campi dierum nominibus Coreanis prioribus (vide [README.ko.md](README.ko.md)) creati sunt, eos in praeceptis operis in pagina GitHub singulos in `Start date`, `Target date`, `Actual start` et `Actual finish` renomina. Aliter scriptum campos non inventos et campos operis enumerat, et consistit antequam quaestionem in opus inferat. Idem fit si optio `Status` (Todo, In Progress, Done) deest.
3. Per `git diff CLAUDE-snippet.md` vide num tabula "Issue workflow settings" nova capita habeat. Si habet, ea in tabulam `CLAUDE.md` adde et imple (exempli gratia `Worktree setup`: mandata quae novum worktree parant, quod caput si deest pro `none` legitur; `Decision records`: plica commentariorum decretorum, quod caput si deest pro `none` legitur; `Diagram tool`: instrumentum quod ordinem subquaestionum in inscriptione pingit, vel `none` ut HTML ipsius scripti adhibeatur). Si tabula tua adhuc nomina capitum Coreana priora habet, ea in nomina Anglica fragmenti (snippet) muta (Default branch, Read first, Glossary, Unconfirmed facts, Run and check, Review server, Code rules, User-only decisions, Riskiest failure, Irreversible actions, Structure review scope, GitHub project, Milestones, Gates, Code review tools), et pro priore verbo Coreano quod "nihil" significabat scribe `none`. Caput "Code rules" novum non est, sed valor eius praedefinitus nunc `docs/issue-workflow/code-rules.md` nominat: repositorium antea institutum hoc documentum capiti suo "Code rules" addit iuxta regulas proprias, quae priores sunt.
4. Repositorium institutum inserendo fragmentum in `CLAUDE.md` semel mutatur: regulas insertas dele et lineam `@CLAUDE-snippet.md` adde. Tabulam praeceptorum impletam serva.

## Quae omitti possunt

- **Opus GitHub**: si caput "GitHub project" in tabula praeceptorum `none` ponitur, gradus qui `project-status.sh` vocant praetermittuntur.
- **Termini (milestones)**: si caput "Milestones" `none` ponitur, termini non adduntur.
- **Alia instrumenta recensionis**: tantum instrumenta in capite "Code review tools" scripta adhibentur. Praefinitum est unum subagens (subagent) Claude Code.

## Quae requiruntur

- `gh` 2.80 vel recentior (utitur `--parent`, `--blocked-by` et campo `blockedBy`), `jq`, `git`
- Ambitus (scope) `project` in `gh auth` (non necessarius si "GitHub project" `none` est)
- `bash`, `awk`, `date` (in macOS et Linux ex more praesto sunt)

A lingua vel compage (framework) repositorii non pendet. Scripta tantum testa (shell) et mandatis supra positis utuntur, itaque in repositorio cuiusvis linguae eodem modo currunt. Instrumenta huic exemplari addita quoque a nullius linguae ambitu exsecutionis (runtime) pendent.
