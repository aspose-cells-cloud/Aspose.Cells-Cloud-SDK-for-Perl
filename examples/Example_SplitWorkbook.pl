#!/usr/bin/env perl
use strict;
use warnings;
use utf8;

use FindBin qw($Bin);
use lib "$Bin", "$Bin/../lib";

use JSON qw(encode_json);
use common qw(
    client_from_env data_path output_path ensure_folder upload_file
    decode_body run
);
use AsposeCellsCloud::DataProcessing qw(split_spreadsheet split_remote_spreadsheet out_format to);
use AsposeCellsCloud::WorkbookRef;

my $FOLDER     = 'PerlSDKExamples';
my $NAME       = 'EmployeeSalesSummary.xlsx';
my $OUT_FOLDER = "$FOLDER/Split";

run(sub {
    my $client = client_from_env();

    split_spreadsheet(
        $client,
        data_path($NAME),
        output_path('EmployeeSalesSummary-split.zip'),
        [out_format('pdf'), to(3)],
    );
    print "Local split zip written to examples/output/\n";

    ensure_folder($client, $FOLDER);
    ensure_folder($client, $OUT_FOLDER);
    upload_file($client, data_path($NAME), "$FOLDER/$NAME");

    my $response = split_remote_spreadsheet(
        $client,
        AsposeCellsCloud::WorkbookRef->new(name => $NAME, folder => $FOLDER),
        $OUT_FOLDER,
        [out_format('pdf'), to(3)],
    );
    print "Cloud split result: ", encode_json(decode_body($response) // {}), "\n";
});
