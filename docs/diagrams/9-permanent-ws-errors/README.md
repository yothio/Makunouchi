# 恒久的な接続エラーで再接続を止め、理由を表示する

**意図**: 存在しない開催回や不正なトークンでは再接続を止め、利用者に理由を表示する([Issue 9](https://github.com/yothio/Makunouchi/issues/9))。
変更: [PR 60](https://github.com/yothio/Makunouchi/pull/60)

## 全体図

![全体図](./overview.svg)

## 条件ごとの挙動

![条件ごとの挙動](./behavior.svg)

## 詳しい図

<details>
<summary>シーケンス図</summary>

![シーケンス図](./sequence.svg)

</details>

<details>
<summary>フロー図(接続)</summary>

![フロー図(connect)](./flow-connect.svg)

</details>

<details>
<summary>クラス図(クライアント、Worker)</summary>

触るモジュールが8個を超えるため、クライアントと Worker に分け、同じ構造の画面とフックはまとめた。

![クラス図(クライアント) 変更前](./class-client-before.svg)

![クラス図(クライアント) 変更後](./class-client-after.svg)

![クラス図(Worker) 変更前](./class-worker-before.svg)

![クラス図(Worker) 変更後](./class-worker-after.svg)

</details>
