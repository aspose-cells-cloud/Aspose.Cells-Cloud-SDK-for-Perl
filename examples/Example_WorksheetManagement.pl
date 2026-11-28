#!/usr/bin/env perl
use strict;
use warnings;
use utf8;

use FindBin qw($Bin);
use lib "$Bin", "$Bin/../lib";

use common qw(client_from_env output_path run);
use AsposeCellsCloud::Editor qw(
    create_spreadsheet add_worksheet rename_worksheet list_worksheets
);

run(sub {
    my $client = client_from_env();
    my $created = output_path('created.xlsx');
    my $added   = output_path('created-with-summary.xlsx');
    my $renamed = output_path('created-renamed.xlsx');

    create_spreadsheet($client, $created);
    add_worksheet($client, $created, $added, 'Summary');
    rename_worksheet($client, $added, $renamed, 'Summary', 'Overview');

    my $sheets = list_worksheets($client, $renamed);
    print "Worksheets: ", join(', ', map { $_->name . ' (' . $_->type . ')' } @$sheets), "\n";
});
