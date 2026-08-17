---
name: level-up
description: 物語の節目でキャラクターをレベルアップさせる（マイルストーン方式）。rules/advancement.mdの手順に従う。
---

# レベルアップ

1. `campaign/current_state.md` と `players/<active>/quest_log.md` を見て、大きな目標達成や節目に該当するか確認する。該当しなければユーザーに提案するだけにとどめ、強制しない。
2. `rules/advancement.md` の手順に従い、以下を `rules-referee` subagentに依頼して確定する：
   - HP最大値の増加（ヒットダイス+CON修正）
   - 熟練ボーナスの上昇判定
   - 呪文スロット増加（該当クラスのみ、`rules/magic.md`参照）
3. 3レベルごとに追加する熟練スキルを `rules/classes_and_skills.md` から選ばせる。
4. `players/<active>/character.md` と `skills.md` を更新する。アクティブでない他キャラクターのファイルには触れない。
