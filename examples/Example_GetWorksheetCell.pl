#!/usr/bin/env perl
use strict;
use warnings;
use utf8;

use FindBin qw($Bin);
use lib "$Bin", "$Bin/../lib";

use JSON qw(encode_json);
use common qw(
    client_from_env data_path ensure_folder upload_file do_request
    decode_body run
);
use AsposeCellsCloud::Request::GetWorksheetCellRequest;

my $FOLDER = 'PerlSDKExamples';
my $NAME   = 'Book1.xlsx';

run(sub {
    my $client = client_from_env();
    ensure_folder($client, $FOLDER);
    upload_file($client, data_path($NAME), "$FOLDER/$NAME");

    my $response = do_request(
        $client,
        AsposeCellsCloud::Request::GetWorksheetCellRequest->new(
            name              => $NAME,
            sheetName         => 'Sheet1',
            cellOrMethodName  => 'A1',
            folder            => $FOLDER,
        )
    );

    print "Cell A1: ", encode_json(decode_body($response) // {}), "\n";
});
