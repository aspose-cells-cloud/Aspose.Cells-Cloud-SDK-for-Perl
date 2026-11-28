#!/usr/bin/env perl
use strict;
use warnings;
use utf8;

use FindBin qw($Bin);
use lib "$Bin", "$Bin/../lib";

use common qw(client_from_env data_path output_path run);
use AsposeCellsCloud::Converter qw(convert FORMAT_PDF);

run(sub {
    my $client = client_from_env();
    my $output = output_path('EmployeeSalesSummary.pdf');

    convert($client, data_path('EmployeeSalesSummary.xlsx'), $output, FORMAT_PDF);

    print "Converted EmployeeSalesSummary.xlsx to $output\n";
});
