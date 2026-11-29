---
name: lawnicons-fork-sync
description: >-
  Sync pvolkov/lawnicons fork with LawnchairLauncher/lawnicons upstream, report
  new icons and custom conflicts, then build a debug APK with local edits.
  Use when the user asks to sync the fork, merge upstream, list new icons,
  what upstream added, rebuild APK, assembleDebug, синхронизировать форк,
  что нового, собрать APK, or refresh from upstream.
---

# Lawnicons fork sync

Recurring workflow for this fork: merge `upstream/develop` into local `develop`, preserve customs, report deltas, build debug APK.

## Remotes and branch

| Remote | Repo |
|--------|------|
| `origin` | `https://github.com/pvolkov/lawnicons.git` |
| `upstream` | `https://github.com/LawnchairLauncher/lawnicons.git` |

Working branch: **`develop`**.

PowerShell: chain with `;`, not `&&`.

## Checklist

```
- [ ] 1. Fetch upstream
- [ ] 2. Note pre-merge HEAD / merge-base
- [ ] 3. Merge upstream/develop
- [ ] 4. Resolve conflicts (preserve customs; ask on real drawable clashes)
- [ ] 5. Report new icons + conflicts
- [ ] 6. Build debug APK (if asked or as part of full sync)
- [ ] 7. Commit / push only if user explicitly asks
```

## 1–3. Sync

```powershell
git fetch upstream
git merge upstream/develop
```

If merge is clean, continue. If conflicts: resolve carefully (next section).

Before merge, capture baseline for the report:

```powershell
$base = git merge-base HEAD upstream/develop
```

## 4. Conflict resolution

Key files: `app/assets/appfilter.xml`, `svgs/*.svg`.

**Preserve** fork customs listed in [customs.md](customs.md) unless the user chooses upstream.

Distinguish:

| Kind | Action |
|------|--------|
| Alphabetical adjacency only (unrelated neighbors) | Keep both; sort correctly |
| Same component, different `drawable` or `name` | **Ask the user** — do not guess |
| Upstream adds icon fork already has under another drawable name | Report as conflict; ask |

Known recurring clashes: `t_investing` vs upstream `t_bank`, `t_mob` vs `t_bank`. Boxer is upstream `boxer` (custom `omnissa_boxer` removed).

Do **not** auto-delete custom SVGs unless the user confirms (or the entry was switched to an upstream drawable and the custom file is unused).

`icontool.py` may fail on older Python (e.g. 3.8). Prefer manual `appfilter.xml` / SVG edits, or use Python ≥3.10 if available.

## 5. Report new icons

After a successful merge (or dry compare without merging):

```powershell
powershell -File .cursor/skills/lawnicons-fork-sync/scripts/list-new-svgs.ps1 -Base $base -Tip upstream/develop
```

If `$base` was not saved, use:

```powershell
powershell -File .cursor/skills/lawnicons-fork-sync/scripts/list-new-svgs.ps1 -Base origin/develop -Tip upstream/develop
```

Also scan conflict/resolution notes against [customs.md](customs.md) and surface **real** custom↔upstream conflicts separately from the new-icon list.

Report format (concise):

1. Merge result (clean / conflicts resolved)
2. Count of new SVGs (+ optional path to a saved list if huge)
3. Custom conflicts needing a decision (if any)
4. Whether APK was / will be built

For 100+ new icons: summarize count + highlight notable names; offer a file under a temp/agent-tools path rather than dumping thousands of lines in chat.

## 6. Build debug APK

Requirements: **JDK 21**, enough heap for AAPT2.

```powershell
$env:JAVA_HOME = "C:\Users\pvolkov\AppData\Local\Programs\Eclipse Adoptium\jdk-21"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
Remove-Item Env:GRADLE_USER_HOME -ErrorAction SilentlyContinue
$env:GRADLE_OPTS = "-Xmx8g"
.\gradlew.bat assembleDebug --no-daemon --no-configuration-cache
```

- Do **not** use the Cursor sandbox `GRADLE_USER_HOME` if deps fail or JitPack times out; clear it as above and retry.
- On JitPack / network timeout: retry once with the same command.
- APK output: `app/build/outputs/apk/app/debug/Lawnicons *.apk` — report the full path.

Partial runs: if user only asks to build, skip sync. If only sync/report, skip build unless they want it.

## 7. Git hygiene

- **Never** commit or push unless the user explicitly asks.
- After sync+build with local resolutions, say the working tree state and ask before commit.
- Do not amend, force-push, or skip hooks unless the user explicitly requests it.

## Related tasks (same skill)

| User intent | Steps |
|-------------|--------|
| Full refresh | Sync → report → build |
| Only what’s new | Fetch + list-new-svgs (merge optional) |
| Only APK | Build section only |
| Icon add/link/remove | Edit `svgs/` + `app/assets/appfilter.xml`; keep alphabetical order; see customs.md |
