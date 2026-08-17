---
name: create-character
description: 新規プレイヤーキャラクター（セーブスロット）を作成する。既存キャラクターのアイテム・スキル・関係性・好感度は一切引き継がない、完全に独立した新スロットを作る。
---

# 新規キャラクター作成

**重要：この手順の中で、既存の `players/<他slug>/` 配下のファイルを読んではいけない。** 新規キャラは常にゼロから作る。

1. ユーザーにキャラクターのコンセプト（名前・クラス）をヒアリングする。`rules/classes_and_skills.md` のクラス一覧を提示する。
2. `rules/character_creation.md` の手順に従い、能力値配分・HP・AC・熟練スキル・所持品を確定する（`rules/items_and_equipment.md` 参照）。数値の妥当性チェックは `rules-referee` subagentに依頼してよい。
3. slug（英数字、他スロットと重複しない識別子）を決める。既存slugは `players/index.md` の表で確認する。
4. `players/<new_slug>/` ディレクトリを新規作成し、以下を**テンプレートから空の状態で**作る（他キャラのファイルをコピーしない）：
   - `character.md`（`rules/character_creation.md` の保存フォーマットに従う）
   - `inventory.md`（初期装備のみ）
   - `skills.md`（初期熟練スキルのみ）
   - `relationships.md`（空。NPCとの関係値は0＝中立からスタート。`world/npcs/<slug>.md` の初期値を参照してよいが、他キャラの`relationships.md`は参照しない）
   - `quest_log.md`（空）
   - `memory_summary.md`（空）
   - `sessions/`（空ディレクトリ）
5. `players/index.md` の表に新しい行を追加し、`current_active` をこの新しいslugに更新する。
6. `campaign/current_state.md` は必要に応じて更新する（新キャラの物語の出発点をどこにするか）。

完了したら `start-session` skillに引き継いでプレイを開始してよい。
