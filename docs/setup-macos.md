# macOSで学習環境を用意する

## 1. macOSと開発ツールの確認

ターミナルで次を実行します。

```sh
sw_vers -productVersion
uname -m
xcode-select -p
brew --version
```

`xcode-select -p` がエラーになる場合は、`xcode-select --install` を実行してAppleのコマンドラインツールを入れます。Homebrewが入っていない場合は、公式の導入手順に沿ってインストールし、最後に表示されるシェルの設定手順を実行します。 [Homebrewの導入手順](https://docs.brew.sh/Installation)

## 2. 開発用Perlを用意する

以下はリポジトリのルートで実行します。

```sh
brew install perl
export PATH="$(brew --prefix perl)/bin:$PATH"
command -v perl
perl -V:version -V:archname
perl lessons/00-setup/examples/hello.pl
```

`command -v perl` の結果が `$(brew --prefix perl)/bin/perl` に対応するパスになり、「こんにちは、Perl！」が表示されれば、工程1を始められます。

## 3. GUI用の依存関係を入れる

```sh
brew install cpanminus tcl-tk
export PATH="$(brew --prefix tcl-tk)/bin:$PATH"
perl "$(brew --prefix cpanminus)/bin/cpanm" \
  --from https://www.cpan.org --local-lib-contained "$PWD/local" --installdeps .
```

Tkは画面の部品を提供し、TkxはPerlからTkを操作するためのインターフェースです。`cpanm` は `cpanfile` を読み、Perlモジュールをこのリポジトリの `local/` に入れます。このフォルダーはGitの対象外です。 [HomebrewのTcl/Tk](https://formulae.brew.sh/formula/tcl-tk) · [Tkxのドキュメント](https://metacpan.org/pod/Tkx)

### CPANから取得できない場合

次の配布ファイルをダウンロードし、リポジトリの `local/downloads/` に置きます。

- [Tcl 1.53の配布ファイル](https://cpan.metacpan.org/authors/id/V/VK/VKON/Tcl-1.53.tar.gz)
- [Tkx 1.10の配布ファイル](https://cpan.metacpan.org/authors/id/C/CA/CAC/Tkx-1.10.tar.gz)

```sh
perl "$(brew --prefix cpanminus)/bin/cpanm" \
  --local-lib-contained "$PWD/local" \
  ./local/downloads/Tcl-1.53.tar.gz ./local/downloads/Tkx-1.10.tar.gz
```

## 4. GUIの起動を確かめる

新しいターミナルを開いたら、リポジトリのルートに移動してから次を実行します。

```sh
export PATH="$(brew --prefix perl)/bin:$PATH"
perl lessons/00-setup/examples/gui-check.pl
```

スクリプトは起動時にリポジトリの `local/lib/perl5` からモジュールを探します。ウィンドウが開き、ターミナルに `Tk … (aqua)` と表示されます。[工程0](../lessons/00-setup/README.md)に沿って日本語入力とボタンを試します。

`Can't locate Tkx.pm` が出た場合は、`local/lib/perl5/Tkx.pm` があるか確認します。ファイルがなければ、リポジトリのルートで手順3のインストールを実行します。モジュールのビルドに失敗した場合は、`command -v perl tclsh` で両方がHomebrewのパスにあることを確認してから再実行します。

`loadable library and perl binaries are mismatched` が出た場合は、`command -v perl` でHomebrew版のPerlが選ばれているか確認します。HomebrewでPerlを更新した直後なら、新しいPerlでTclモジュールをビルドし直します。

初期セットアップではApple Silicon、macOS 26.6.2、Perl 5.44.0、Tcl/Tk 9.1.0、Tclモジュール1.53、Tkx 1.10で、ウィンドウ表示と日本語の受け渡しを確認しました。
