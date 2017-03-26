#!/usr/bin/perl -w
# source: https://perlmaven.com/how-to-read-a-csv-file-using-perl
use strict;
use Text::CSV;
use Data::Dumper;

my $csv = Text::CSV->new({ sep_char => ',' });
$_ = <>;
chop;
my @colnames = split /,/, $_;
map { s/^.|.$//g } @colnames;

$csv->column_names(@colnames);

while ($_=$csv->getline_hr(*STDIN)) {
#    print Dumper $_;
    print '|[[http://www.monetdb.org/bugzilla/show_bug.cgi?id=';
    print $_->{'Bug ID'};
    print '][' . $_->{'Bug ID'} . ": " . $_->{'Summary'} . ']]';
    $_->{'Changed'} =~ s/\s\d+:\d+:\d+//;
    print "|" . $_->{'Changed'} . " |\n";
}

