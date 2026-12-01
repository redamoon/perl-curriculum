# 工程1　文字数と行数を数える

変数、条件分岐、関数を使って、文章の文字数と行数を集計します。Perlを用意できたら始められます。

## 日本語を文字として数える

```perl
use strict;
use warnings;
use utf8;

my $text = 'こんにちは';
print length($text), "\n"; # 5
```

`my $text` で文字列を入れる変数を宣言します。`use strict;` は宣言していない変数の使用などをエラーにし、`use warnings;` は未初期化の値を使ったときなどに警告を出します。

UTF-8で「こんにちは」を表すには15バイト必要です。Perlで文字列にデコードした状態なら、`length` で5文字と数えられます。ファイルから受け取る場合は、例のように標準入力を `:encoding(UTF-8)` で開いて読みます。

## 集計ルール

- 文字数には空白と改行も含める。`length` で数えるため、結合文字や一部の絵文字は見た目より多い文字数になる。
- 空文字の行数は0。それ以外は改行の数に1を足す。末尾に改行があれば、その後の空行も数える。
- CRLFで改行されている入力は、LFにそろえてから数える。

## 例を動かす

リポジトリのルートから、`<` でファイルの内容を標準入力に渡します。

```sh
perl lessons/01-text-basics/examples/count-text.pl < samples/empty.txt
perl lessons/01-text-basics/examples/count-text.pl < samples/japanese.txt
perl lessons/01-text-basics/examples/count-text.pl < samples/multiline.txt
```

期待値は順に「0文字・0行」「5文字・1行」「3文字・2行」です。`japanese.txt` と `multiline.txt` は、末尾の改行を入れずに保存しています。例の `tr/\n/\n/` は、改行を同じ改行に置き換えた件数を返します。

## 完了条件

- [ ] 3つのサンプルで期待どおりの結果が出た。
- [ ] 末尾の改行の有無で行数が変わる理由を説明できた。
- [ ] 文字数とバイト数の違いを説明できた。
- [ ] 自分のカウンターを `app/bin/text-checker.pl` に置いた。

[練習課題](exercises.md) · [Perlの基本構文と使いどころ](../../docs/perl-basics.md) · [カリキュラム全体](../../docs/curriculum.md)
