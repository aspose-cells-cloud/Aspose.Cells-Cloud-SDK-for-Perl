package common;

use strict;
use warnings;
use utf8;

use Exporter 'import';
use File::Path qw(make_path);
use File::Spec;
use File::Basename qw(dirname);
use JSON qw(decode_json);

use AsposeCellsCloud::CellsApi;
use AsposeCellsCloud::Internal::SdkUtil qw(execute);
use AsposeCellsCloud::Request::CreateFolderRequest;
use AsposeCellsCloud::Request::DeleteFileRequest;
use AsposeCellsCloud::Request::DownloadFileRequest;
use AsposeCellsCloud::Request::UploadFileRequest;

our @EXPORT_OK = qw(
    client_from_env data_path output_path do_request ensure_folder
    upload_file download_file decode_body run
);

sub client_from_env {
    my $client_id = $ENV{'CellsCloudClientId'} // $ENV{'ProductClientId'};
    my $client_secret = $ENV{'CellsCloudClientSecret'} // $ENV{'ProductClientSecret'};

    die "Set CellsCloudClientId and CellsCloudClientSecret "
        . "(optionally CellsCloudApiBaseUrl) before running an example.\n"
        unless defined $client_id && length $client_id
            && defined $client_secret && length $client_secret;

    return AsposeCellsCloud::CellsApi->new(
        client_id     => $client_id,
        client_secret => $client_secret,
        base_url      => $ENV{'CellsCloudApiBaseUrl'} // 'https://api.aspose.cloud',
        api_version   => 'v4.0',
    );
}

my $HERE = dirname(File::Spec->rel2abs(__FILE__));

sub data_path {
    my ($name) = @_;
    return File::Spec->catfile($HERE, 'data', $name);
}

sub output_path {
    my ($name) = @_;
    my $dir = File::Spec->catdir($HERE, 'output');
    make_path($dir) unless -d $dir;
    return File::Spec->catfile($dir, $name);
}

sub do_request {
    my ($client, $request) = @_;
    return execute($client, $request);
}

sub ensure_folder {
    my ($client, $path) = @_;
    eval {
        do_request($client, AsposeCellsCloud::Request::CreateFolderRequest->new(path => $path));
        1;
    };
    return;
}

sub upload_file {
    my ($client, $local, $remote) = @_;
    my $request = AsposeCellsCloud::Request::UploadFileRequest->new(path => $remote);
    return execute($client, $request, files => { UploadFiles => $local });
}

sub download_file {
    my ($client, $remote) = @_;
    my $request = AsposeCellsCloud::Request::DownloadFileRequest->new(path => $remote);
    return execute($client, $request);
}

sub decode_body {
    my ($body) = @_;
    return undef unless defined $body && length $body;
    return decode_json($body);
}

sub run {
    my ($main) = @_;
    my $ok = eval { $main->(); 1 };
    unless ($ok) {
        my $error = $@ || 'unknown error';
        print STDERR "Error: $error";
        exit 1;
    }
    return;
}

1;
