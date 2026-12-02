# 恒久的な接続エラーで再接続を止め、理由を表示する

**意図**: 存在しない開催回や不正なトークンでは再接続を止め、利用者に理由を表示する([Issue 9](https://github.com/yothio/Makunouchi/issues/9))。
変更: [PR 60](https://github.com/yothio/Makunouchi/pull/60)

青緑は追加・変更、赤の点線は削除か食い違い。条件ごとの挙動の図では、緑が意図通り、赤が食い違い、太枠が変更前から内容が変わったセル。

## シーケンス図

![シーケンス図](./sequence.svg)

## 条件ごとの挙動

![条件ごとの挙動](./behavior.svg)

## クラス図(クライアント)

触るモジュールが8個を超えるため、クライアントと Worker に分け、同じ構造の画面とフックはまとめた。

![変更前](./class-client-before.svg)

![変更後](./class-client-after.svg)

## クラス図(Worker)

![変更前](./class-worker-before.svg)

![変更後](./class-worker-after.svg)
