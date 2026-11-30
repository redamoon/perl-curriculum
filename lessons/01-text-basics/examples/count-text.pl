use strict;
use warnings;
use utf8;

binmode STDIN, ':encoding(UTF-8)' or die "標準入力の設定に失敗しました: $!";
binmode STDOUT, ':encoding(UTF-8)' or die "標準出力の設定に失敗しました: $!";

my $text = do {
    local $/;
    <STDIN>;
} // '';
$text =~ s/\r\n/\n/g;

printf "文字数　%d\n", count_characters($text);
printf "行数　%d\n", count_lines($text);

sub count_characters {
    my ($text) = @_;
    return length($text);
}

sub count_lines {
    my ($text) = @_;
    return 0 if $text eq '';

    my $newlines = ($text =~ tr/\n/\n/);
    return $newlines + 1;
}
