#!/usr/bin/env perl
use strict;
use warnings;
use utf8;

use FindBin qw($Bin);
use lib "$Bin", "$Bin/../lib";

use common qw(
    client_from_env data_path output_path ensure_folder upload_file
    download_file run
);
use AsposeCellsCloud::Searcher qw(replace replace_workbook);
use AsposeCellsCloud::WorkbookRef;

my $FOLDER = 'PerlSDKExamples';
my $NAME   = 'BookText.xlsx';

run(sub {
    my $client = client_from_env();

    replace(
        $client,
        data_path($NAME),
        output_path('BookText-replaced.xlsx'),
        'Bike',
        'Cycling',
    );
    print "Local replacement written to examples/output/\n";

    ensure_folder($client, $FOLDER);
    upload_file($client, data_path($NAME), "$FOLDER/$NAME");
    replace_workbook(
        $client,
        AsposeCellsCloud::WorkbookRef->new(name => $NAME, folder => $FOLDER),
        'Bike',
        'Cycling',
    );

    my $updated = download_file($client, "$FOLDER/$NAME");
    my $output  = output_path('BookText-cloud-replaced.xlsx');
    open(my $fh, '>:raw', $output) or die "open $output: $!";
    print {$fh} $updated;
    close($fh);
    print "Cloud replacement downloaded to $output\n";
});
