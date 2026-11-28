#!/usr/bin/env perl
use strict;
use warnings;
use utf8;

use FindBin qw($Bin);
use lib "$Bin", "$Bin/../lib";

use common qw(client_from_env data_path output_path ensure_folder upload_file run);
use AsposeCellsCloud::Converter qw(
    convert workbook worksheet FORMAT_CSV FORMAT_PDF
);
use AsposeCellsCloud::WorkbookRef;

my $FOLDER = 'PerlSDKExamples';
my $NAME   = 'EmployeeSalesSummary.xlsx';

run(sub {
    my $client = client_from_env();

    convert($client, data_path($NAME), output_path('EmployeeSalesSummary.pdf'), FORMAT_PDF);
    convert($client, data_path($NAME), output_path('EmployeeSalesSummary.csv'), FORMAT_CSV);

    ensure_folder($client, $FOLDER);
    upload_file($client, data_path($NAME), "$FOLDER/$NAME");

    my $ref = AsposeCellsCloud::WorkbookRef->new(name => $NAME, folder => $FOLDER);
    workbook($client, $ref, output_path('EmployeeSalesSummary-cloud.pdf'), FORMAT_PDF);
    worksheet($client, $ref, 'Sales', output_path('EmployeeSalesSummary-Sales.pdf'), FORMAT_PDF);

    print "Local and cloud conversions written to examples/output/\n";
});
