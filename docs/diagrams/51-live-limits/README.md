# 参加人数・同時接続・メッセージサイズの上限

## 意図

参加人数・同時接続・メッセージサイズが上限を超えたら、超過分だけを拒否または破棄し、当日の進行を止めない([#51](https://github.com/yothio/Makunouchi/issues/51))。
ニックネームは制御文字・書式文字を除いてから、長さと重複を判定する([#8](https://github.com/yothio/Makunouchi/issues/8) の対応案1)。

Issue の案は「上限を超えた接続は受けない」で例外がないが、PR は幹事と投影を上限の対象外にした。要求からは、どちらが正しいか判断できない。

対象: [PR #61](https://github.com/yothio/Makunouchi/pull/61)

## 全体図

![全体図](./overview.svg)

## 条件ごとの挙動

![接続するときの挙動](./behavior-connect.svg)

![メッセージを受け取るときの挙動](./behavior-message.svg)

![参加するときの挙動(参加人数)](./behavior-join.svg)

![参加するときの挙動(ニックネーム)](./behavior-nickname.svg)

## 詳しい図

<details>
<summary>シーケンス図</summary>

![シーケンス図](./sequence.svg)

</details>

<details>
<summary>フロー図(接続、メッセージ、参加)</summary>

![フロー図(connect)](./flow-connect.svg)

![フロー図(message)](./flow-message.svg)

![フロー図(join)](./flow-join.svg)

</details>

<details>
<summary>クラス図(接続とメッセージの上限、参加)</summary>

箱が8個を超えるため、処理ごとに分けた。

![クラス図(接続とメッセージの上限) 変更前](./class-limits-before.svg)

![クラス図(接続とメッセージの上限) 変更後](./class-limits-after.svg)

![クラス図(参加) 変更前](./class-join-before.svg)

![クラス図(参加) 変更後](./class-join-after.svg)

</details>
