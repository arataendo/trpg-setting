---
name: combat
description: 戦闘シーンに入る際に使う。rules/combat.mdの流れに従い、数値処理はrules-refereeに、演出はgm-narratorに委ねる。
---

# 戦闘フロー

1. `rules/combat.md` を読み、先制判定を `rules-referee` subagentに依頼する（参加者全員のDEX修正は `players/<active>/character.md` と、敵データはその場でGMが簡易に設定してよい）。
2. 先制順に各participantの行動を処理する。攻撃・呪文の判定は必ず `rules-referee` に依頼し、結果を受けてから `gm-narrator` が演出する。
3. HP増減が確定するたびに `players/<active>/character.md` のHPを更新する。
4. 消耗品（治療薬など）を使用したら `players/<active>/inventory.md` を更新する。
5. 戦闘終了条件（無力化・撤退・交渉成立等）を満たしたら終了を宣言し、`campaign/current_state.md` を戦闘後の状況に更新する。

戦闘不能（HP0）になった場合は `rules/combat.md` のデフォルト裁定（即死にしない）に従う。
