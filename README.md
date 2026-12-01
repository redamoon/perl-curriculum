# Perlで作る文章チェックノート

Perlの基礎を学びながら、文字数・行数の集計、検索、置換、保存ができるmacOSアプリを作るための学習リポジトリです。

## 始め方

1. [macOSの環境構築](docs/setup-macos.md)で開発用PerlとGUIの依存関係を用意する。
2. [工程0](lessons/00-setup/README.md)でPerlの実行とウィンドウの起動を確かめる。
3. [工程1](lessons/01-text-basics/README.md)で日本語の文字数と行数を数える。

工程1の実行例です。リポジトリのルートで実行します。

```sh
perl lessons/01-text-basics/examples/count-text.pl < samples/multiline.txt
```

## 学習の進め方

[カリキュラム全体](docs/curriculum.md)には工程0〜7の目標・実習・完了条件があります。短い例で仕組みを試し、課題で書いた機能を [app/](app/README.md) に追加します。試した入力や気づきは [学習記録](notes/learning-log.md)に残します。

[Perlの基本構文と使いどころ](docs/perl-basics.md)では、集計・検索・置換・保存で使う構文を実行例と一緒に確認できます。
