# admin: 質問の並び替え 変更前後の図

意図: 主催者は、質問を作成したあとでも、質問の順番を入れ替えられるべき。操作方法は、主催者が選んだドラッグ&ドロップとする。

実装前の計画をレビューするための図。Issue はない。変更後は [設計書](../../superpowers/specs/2026-12-03-admin-question-reorder-design.md) の承認待ちの版（コミット `6106805`）、変更前は `main` のコードをもとにした。
依頼から読み取れない細部は、無彩色にしている。
`PositionsController`、`move_to`、`append_to_list` など、設計書が実装に任せている名前は、未コミットの下書きの実装から借りた。

## 全体図

![全体図](./overview.svg)

## 条件ごとの挙動

![条件ごとの挙動: 主催者の操作](./behavior-list.svg)

![条件ごとの挙動: 並び替えを保存した結果](./behavior-save.svg)

![条件ごとの挙動: 質問の数と JS](./behavior-handle.svg)

未ログインのときの応答と画面は、設計書に書かれていないので省いた。

## シーケンス図

<details>
<summary>シーケンス図: 一覧・並び替え・追加と削除・開催回の作成</summary>

![シーケンス図](./sequence.svg)

</details>

## クラス図

<details>
<summary>クラス図: 変更前と変更後</summary>

![クラス図 変更前](./class-before.svg)

![クラス図 変更後](./class-after.svg)

</details>

## 省いた図

フロー図は省いた。並び替えの判定と結果は 1 対 1 で、判定の順序は設計書に決まりがないため。
