# キャラクター作成

`.claude/skills/create-character/SKILL.md` から呼ばれる手順の詳細ルール。新規キャラは既存キャラのファイルを一切参照しない。

## 手順
1. **コンセプト**：名前・簡単な人物像を決める
2. **クラス選択**：`classes_and_skills.md` から1つ（戦士／魔法使い／盗賊／神官）
3. **能力値**：6能力すべて修正値0からスタートし、合計+6点を配分。1能力あたり最大+3、最低-1
4. **初期HP**：クラスのヒットダイス最大値 + CON修正
5. **AC(防御力)**：10 + DEX修正 + 装備ボーナス（`items_and_equipment.md`）
6. **熟練スキル**：クラスごとに指定された数だけ`classes_and_skills.md`のスキル一覧から選択
7. **所持品・所持金**：`items_and_equipment.md` のクラス別初期装備
8. **背景**：世界観に沿った簡単な背景を1〜2文（`world/00_premise.md`と矛盾しないか確認）

## 保存先
`players/<character_slug>/character.md` に以下の形式で保存する：

```markdown
# [キャラクター名]

- slug: [character_slug]
- クラス：
- レベル：1
- 能力値：STR.. DEX.. CON.. INT.. WIS.. CHA..
- HP：現在/最大
- AC：
- 熟練ボーナス：+2
- 熟練スキル：
- 背景：
```

`inventory.md` `skills.md` `relationships.md` `quest_log.md` `memory_summary.md` は空の状態（テンプレートのみ）で同時に作成する。他キャラクターの同名ファイルは絶対に参照・コピーしない。
