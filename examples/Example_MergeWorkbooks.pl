#!/usr/bin/env perl
use strict;
use warnings;
use utf8;

use FindBin qw($Bin);
use lib "$Bin", "$Bin/../lib";

use common qw(client_from_env data_path output_path do_request ensure_folder upload_file download_file run);
use AsposeCellsCloud::DataProcessing qw(merge_spreadsheet out_format);
use AsposeCellsCloud::Request::PostWorkbooksMergeRequest;

my $FOLDER = 'PerlSDKExamples';

run(sub {
    my $client = client_from_env();

    merge_spreadsheet(
        $client,
        data_path('EmployeeSalesSummary.xlsx'),
        output_path('EmployeeSalesSummary-merged.xlsx'),
        [out_format('xlsx')],
    );
    print "Local merge written to examples/output/\n";

    ensure_folder($client, $FOLDER);
    for my $name ('Book1.xlsx', 'BookText.xlsx') {
        upload_file($client, data_path($name), "$FOLDER/$name");
    }

    do_request(
        $client,
        AsposeCellsCloud::Request::PostWorkbooksMergeRequest->new(
            name      => 'Book1.xlsx',
            mergeWith => "$FOLDER/BookText.xlsx",
            folder    => $FOLDER,
        )
    );

    my $merged = download_file($client, "$FOLDER/Book1.xlsx");
    my $output = output_path('Book1-merged.xlsx');
    open(my $fh, '>:raw', $output) or die "open $output: $!";
    print {$fh} $merged;
    close($fh);
    print "Cloud merge written to $output\n";
});
