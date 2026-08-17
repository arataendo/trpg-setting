---
name: end-session
description: セッション終了時に使う。ログの要約・圧縮、正典ログへの追記、次回開始点の記録を行う。
---

# セッション終了

1. 今回のセッションの出来事を短く要約し、`players/<active>/sessions/session_NNN.md`（連番）として保存する。
2. `players/<active>/sessions/` に3〜4件を超える生ログが溜まっている場合、最も古いものの内容を `players/<active>/memory_summary.md` に畳み込んで追記し、元の生ログファイルは削除してよい（キャラ個人の記憶の圧縮）。
3. プレイ中に新しく確定した世界観設定があれば `world/canon_log.md` に短く追記する（`world/`本体は書き換えない）。
4. 世界レベルで確定した出来事（キャラ非依存）があれば `campaign/history_summary.md` に1〜2行追記する。
5. `campaign/current_state.md` を、次回セッション開始時にそのまま読める状態（現在地・日時・状況要約）に更新する。
6. NPCとの関係値に変化があれば `players/<active>/relationships.md` に反映済みであることを確認する。

他キャラクターのファイルには一切触れない。
