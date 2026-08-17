---
name: start-session
description: セッション開始時に使う。必要最小限のファイルだけを決まった順序でロードし、今の場面からプレイを再開する。
---

# セッション開始

1. `players/index.md` を読み、`current_active` を確認する。
   - 未設定、またはキャラクターが1つも無い場合は `create-character` skillに誘導する。
2. `campaign/current_state.md` を読み、今の日時・場面・居合わせているNPCを把握する。
3. アクティブキャラクターの以下を読む：
   - `players/<active>/character.md`
   - `players/<active>/inventory.md`
   - `players/<active>/skills.md`
   - `players/<active>/relationships.md`
   - `players/<active>/quest_log.md`
   - `players/<active>/memory_summary.md`（直近の物語の流れを思い出す）
4. `current_state.md` の現在地に対応する `world/locations/<slug>.md` を読む。
5. 現在地に「いる」とされているNPCの `world/npcs/<slug>.md` を、いる分だけ読む（全NPCを読まない）。
6. 以上を踏まえ `gm-narrator` subagentとして、直前の続きから情景描写を再開する。

他のキャラクタースロット（`players/`配下の別ディレクトリ）は一切読まない。
