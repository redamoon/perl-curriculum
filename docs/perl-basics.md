# Perlの基本構文と使いどころ

文章チェックノートで使う構文を、集計・検索・置換・保存の場面ごとに紹介します。各例を試すには、ファイルの先頭に次の4行を書き、その下に試したい例を貼って `perl example.pl` で実行します。

~~~perl
use strict;
use warnings;
use utf8;

binmode STDOUT, ':encoding(UTF-8)' or die "標準出力を設定できません: $!";
~~~

`strict` は未宣言の変数などをエラーにし、`warnings` は未初期化の値の使用などを警告します。`utf8` はソースコード内の日本語をUTF-8として読み、`binmode` はターミナルへ出す文字をUTF-8に変換します。 [Perl公式の入門ガイド](https://perldoc.perl.org/perlintro)

## 変数と文字列

本文や文字数のように値を1つ持つときは、`my` でスカラー変数 `$名前` を宣言します。ダブルクォートの中では変数や `\n` が展開されます。`.` は文字列をつなぐ演算子です。

~~~perl
my $text = 'こんにちは';
my $characters = length($text);

print "文字数 $characters\n";        # 文字数 5
print '文字数 ' . $characters . "\n"; # 同じ結果を連結で作る
~~~

`length` はデコード済みの本文を文字として数えます。上の「こんにちは」はUTF-8では15バイト、`length` では5文字です。 [工程1の集計ルール](../lessons/01-text-basics/README.md#集計ルール)

## 配列とハッシュ

複数の値を順番に扱うときは配列 `@名前`、項目名で値を取り出したいときはハッシュ `%名前` を使います。ここでは、本文の各行を配列に入れ、行数をハッシュの `lines` というキーで持たせます。

~~~perl
my @lines = split /\n/, "あ\nい", -1;
push @lines, 'う';

my %stats = (lines => scalar @lines);

print "$lines[0]\n";     # あ
print "$stats{lines}\n"; # 3
~~~

`split` の最後に `-1` を指定すると、末尾の改行の後ろにある空の要素も残ります。`push` は配列の末尾に要素を追加します。配列全体を表すときは `@lines`、先頭の1要素を取るときは `$lines[0]` と書きます。 [Perl公式の入門ガイド](https://perldoc.perl.org/perlintro)

## 条件分岐と繰り返し

検索語が空のときは入力を促し、検索した結果が0件のときは「一致なし」と表示します。`if`、`elsif`、`else` を使うと、条件に応じて処理を切り替えられます。文字列の比較には `eq` や `ne`、数値の比較には `==` や `!=` を使います。

~~~perl
my $keyword = '猫';
my $matches = 0;

if ($keyword eq '') {
    print "検索語を入力してください\n";
} elsif ($matches == 0) {
    print "一致なし\n";
} else {
    print "$matches 件見つかりました\n";
}
~~~

すべての行を順番に処理するときは `for my $line (@lines)`、ファイルを読み終わるまでのように条件が続く間は `while` を使います。`next` は次の繰り返しに進みます。

~~~perl
my @lines = ('最初の行', '', '最後の行');

for my $line (@lines) {
    next if $line eq '';
    print "$line\n"; # 空行を飛ばして表示
}
~~~

`if ($keyword)` では文字列の `'0'` も偽になります。空文字だけを判定するなら `$keyword eq ''` と書きます。値が未定義か調べるときは `defined` を使います。`$keyword // ''` は `undef` の場合に空文字を補い、`'0'` はそのまま返します。 [Perl公式の演算子リファレンス](https://perldoc.perl.org/perlop)

## サブルーチン

集計ボタンと保存後の表示更新など、複数の場所から同じ計算を呼ぶときは `sub` で処理をまとめます。呼び出し時に渡した値は `@_` に入り、`return` で結果を返せます。

~~~perl
sub count_characters {
    my ($text) = @_;
    return length($text);
}

print count_characters('こんにちは'), "\n"; # 5
print count_characters(''), "\n";           # 0
~~~

ボタンが押されたときに実行する処理は、名前のないサブルーチン `sub { ... }` としてTkxに渡せます。 [工程0のGUI実行例](../lessons/00-setup/examples/gui-check.pl)

## 検索と置換

入力された語をそのまま探すときは `index` が使えます。先頭で見つかると `0`、見つからないと `-1` を返すので、`>= 0` で判定します。`=~ /パターン/` は、空白が連続している箇所など、一定のパターンを探すときに使います。

~~~perl
my $text = '猫.  犬.  猫.';
my $keyword = '.';

print "ピリオドが見つかりました\n" if index($text, $keyword) >= 0;
print "半角スペースが連続しています\n" if $text =~ / {2,}/;
~~~

置換は `s/検索パターン/置換先/g` で行います。`g` は一致箇所をすべて処理する指定です。検索語を `\Q` と `\E` で囲むと、ピリオドやアスタリスクも文字として扱えます。プレビューは、元の本文をコピーした変数に対して置換します。

~~~perl
my $text = '猫.  犬.  猫.';
my $from = '.';
my $to = '。';

my $preview = $text;
$preview =~ s/\Q$from\E/$to/g;

print "$preview\n"; # 猫。  犬。  猫。
~~~

置換元が空の場合は、パターンを作る前に入力を促す処理を入れます。置換先が空なら、一致した箇所を削除できます。 [Perl公式の演算子リファレンス](https://perldoc.perl.org/perlop) · [正規表現リファレンス](https://perldoc.perl.org/perlre)

## UTF-8ファイルの読み書き

「開く」操作では `open` の第2引数に `<:encoding(UTF-8)` を指定します。読み込んだバイト列がUTF-8からデコードされるので、日本語を `length` や `index` で扱えます。この例はリポジトリのルートから実行します。

~~~perl
my $path = 'samples/japanese.txt';
open my $input, '<:encoding(UTF-8)', $path
    or die "「$path」を開けません: $!";

while (my $line = <$input>) {
    print $line;
}

close $input or die "「$path」を閉じられません: $!";
~~~

`<$input>` は通常、改行を含む1行を返し、読み終わると `undef` を返します。本文全体を入力欄に入れたい場合は、工程1の実行例のように、読み込みの間だけ `local $/` を使ってまとめて読めます。 [工程1の集計スクリプト](../lessons/01-text-basics/examples/count-text.pl)

「保存」では `>:encoding(UTF-8)` を指定します。`>` は既存ファイルの内容を消して書き始めます。次の例は一時ディレクトリに保存します。

~~~perl
use File::Temp qw(tempdir);

my $directory = tempdir(CLEANUP => 1);
my $path = "$directory/result.txt";
open my $output, '>:encoding(UTF-8)', $path
    or die "「$path」を開けません: $!";

print {$output} "こんにちは\n" or die "「$path」に書き込めません: $!";
close $output or die "「$path」の保存を完了できません: $!";
~~~

`or die` は操作に失敗したときにエラーを出して終了します。`$!` にはOSが返したエラーの理由が入ります。保存時は `close` まで成功した時点で保存済みとして扱います。 [Perl公式のopenリファレンス](https://perldoc.perl.org/functions/open) · [保存と品質確認](curriculum.md)
