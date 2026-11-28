#!/usr/bin/env perl
use strict;
use warnings;
use utf8;

use FindBin qw($Bin);
use lib "$Bin", "$Bin/../lib";

use JSON qw(encode_json);
use common qw(
    client_from_env data_path output_path do_request ensure_folder
    upload_file download_file decode_body run
);
use AsposeCellsCloud::Request::DeleteFileRequest;
use AsposeCellsCloud::Request::GetFilesListRequest;

my $FOLDER = 'PerlSDKExamples';
my $REMOTE = "$FOLDER/Book1.xlsx";

run(sub {
    my $client = client_from_env();
    ensure_folder($client, $FOLDER);

    upload_file($client, data_path('Book1.xlsx'), $REMOTE);
    print "Uploaded Book1.xlsx to $REMOTE\n";

    my $listing = do_request($client, AsposeCellsCloud::Request::GetFilesListRequest->new(path => $FOLDER));
    print "Files in the folder: ", encode_json(decode_body($listing) // {}), "\n";

    my $downloaded = download_file($client, $REMOTE);
    my $output = output_path('Book1-downloaded.xlsx');
    open(my $fh, '>:raw', $output) or die "open $output: $!";
    print {$fh} $downloaded;
    close($fh);
    print "Downloaded to $output\n";

    do_request($client, AsposeCellsCloud::Request::DeleteFileRequest->new(path => $REMOTE));
    print "Deleted $REMOTE\n";
});
