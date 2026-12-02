# 参加人数・同時接続・メッセージサイズの上限

## 意図

参加人数・同時接続・メッセージサイズが上限を超えたら、超過分だけを拒否または破棄し、当日の進行を止めない([#51](https://github.com/yothio/Makunouchi/issues/51))。
ニックネームは制御文字・書式文字を除いてから、長さと重複を判定する([#8](https://github.com/yothio/Makunouchi/issues/8) の対応案1)。

Issue の案は「上限を超えた接続は受けない」で例外がないが、PR は幹事と投影を上限の対象外にした。要求から判断できないため、200本以上の幹事・投影は無彩色にした。

対象: [PR #61](https://github.com/yothio/Makunouchi/pull/61)

## シーケンス図

![シーケンス図](./sequence.svg)

## 条件ごとの挙動

![接続するときの挙動](./behavior-connect.svg)

![メッセージを受け取るときの挙動](./behavior-message.svg)

![参加するときの挙動(参加人数)](./behavior-join.svg)

![参加するときの挙動(ニックネーム)](./behavior-nickname.svg)

## クラス図

箱が8個を超えるため、処理ごとに分けた。

![クラス図(接続とメッセージの上限) 変更前](./class-limits-before.svg)

![クラス図(接続とメッセージの上限) 変更後](./class-limits-after.svg)

![クラス図(参加) 変更前](./class-join-before.svg)

![クラス図(参加) 変更後](./class-join-after.svg)

## 凡例の見方

- 青緑: 追加・変更。シーケンス図では太線が追加、細い線が変更
- 赤の点線枠: 意図と食い違う挙動
- グレーの線: 変わらない呼び出しや依存
- セルの緑は意図通り、赤は食い違い、無彩色はそれ以外。太枠は変更前から内容が変わったセル
