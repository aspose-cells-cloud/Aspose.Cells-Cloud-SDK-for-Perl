#!/usr/bin/env perl
use strict;
use warnings;
use utf8;

use FindBin qw($Bin);
use lib "$Bin", "$Bin/../lib";

use common qw(client_from_env data_path ensure_folder upload_file do_request run);
use AsposeCellsCloud::Object::Protection;
use AsposeCellsCloud::Object::ProtectWorkbookRequest;
use AsposeCellsCloud::Request::DeleteUnProtectWorkbookRequest;
use AsposeCellsCloud::Request::PostProtectWorkbookRequest;

my $FOLDER   = 'PerlSDKExamples';
my $NAME     = 'Book1.xlsx';
my $PASSWORD = 'ExampleSecret123!';

run(sub {
    my $client = client_from_env();
    ensure_folder($client, $FOLDER);
    upload_file($client, data_path($NAME), "$FOLDER/$NAME");

    my $protection = AsposeCellsCloud::Object::Protection->new(Password => $PASSWORD);
    my $settings = AsposeCellsCloud::Object::ProtectWorkbookRequest->new(
        ProtectAllSheets        => $protection,
        ProtectWorkbookStructure => 'All',
        EncryptWithPassword     => $PASSWORD,
    );

    do_request(
        $client,
        AsposeCellsCloud::Request::PostProtectWorkbookRequest->new(
            name                   => $NAME,
            folder                 => $FOLDER,
            protectWorkbookRequest => $settings,
        )
    );
    print "Protected all sheets and the workbook structure.\n";

    do_request(
        $client,
        AsposeCellsCloud::Request::DeleteUnProtectWorkbookRequest->new(
            name     => $NAME,
            password => $PASSWORD,
            folder   => $FOLDER,
        )
    );
    print "Removed the workbook protection.\n";
});
