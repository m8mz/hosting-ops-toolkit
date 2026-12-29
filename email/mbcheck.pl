#!/usr/bin/perl

use warnings;
use v5.14.2;
use Cwd;

my $mailbox = $ARGV[0];
my $time = time;
my @months = ("Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec");
my $oneday = 1 * 60 * 60 * 24;
my $pwd = getcwd();

my @splitbox = split /@/, $mailbox;
my $user = $splitbox[0];
my @pwditems = split '[/.]', $pwd;
my $acct = $pwditems[5];
my $ifbox = $user."_"."$acct"."_if";

if ( length $mailbox ) {
    for ( my $i = 0; $i < 14; $i++ ) {
		my ($sec, $min, $hour, $day, $month, $year) = (localtime($time))[0,1,2,3,4,5];
		say "$months[$month] $day";
		my @output = qx(du -sh .snapshot/{nightly,daily}*/$mailbox);
		print "@output";
		$time = $time - $oneday
	}
} else {
        say 'You need to provide a mailbox to check!';
}

if ( -d $ifbox ) {
	say "\nI have noticed there is an ifbox. Please check this as well.";
	say "mbcheck $ifbox\n"
}
