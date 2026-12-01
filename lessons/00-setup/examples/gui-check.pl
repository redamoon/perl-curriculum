use strict;
use warnings;
use utf8;

use FindBin qw($Bin);
use lib "$Bin/../../../local/lib/perl5";
use Tkx;

printf "Tk %s (%s)\n", Tkx::package_require('Tk'), Tkx::tk_windowingsystem();

my $window = Tkx::widget->new('.');
$window->g_wm_title('Perl GUI 動作確認');

my $input = $window->new_entry(-width => 32);
$input->g_pack(-padx => 12, -pady => 8);

my $result = $window->new_label(-text => '入力して「確認」を押してください');

my $button = $window->new_button(
    -text => '確認',
    -command => sub {
        my $text = $input->get;
        $result->configure(-text => "入力内容　$text");
    },
);
$button->g_pack(-padx => 12, -pady => 4);
$result->g_pack(-padx => 12, -pady => 8);

Tkx::focus($input);
Tkx::MainLoop();
