=begin comment

Copyright (c) 2026 Aspose.Cells Cloud
Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

=end comment

=cut

package AsposeCellsCloud::Internal::SdkUtil;

use strict;
use warnings;
use Carp qw(croak);
use File::Basename qw(basename);
use File::Temp qw(tempfile);
use JSON ();
use Scalar::Util qw(blessed);

use AsposeCellsCloud::DataSource;
use AsposeCellsCloud::WorkbookRef;
use AsposeCellsCloud::Internal::Options qw(apply_options common_parameter);

use Exporter 'import';
our @EXPORT_OK = qw(
    require_arg
    resolve_api_client
    execute
    read_source
    write_sink
    response_json
    response_bytes
    split_workbook_ref
    workbook_params
);

# Croaks when a required argument is missing or an empty string.
sub require_arg {
    my ($value, $message) = @_;
    croak($message) unless defined($value) && $value ne '';
    return;
}

# Accepts either an AsposeCellsCloud::CellsApi (whose {api_client} member is
# the transport) or an AsposeCellsCloud::ApiClient directly.
sub resolve_api_client {
    my ($client) = @_;
    croak("client is required") unless defined $client;

    if (blessed($client) && $client->can('call_api')) {
        return $client;
    }
    if (ref($client) && ref($client) eq 'HASH'
        && defined $client->{'api_client'}) {
        return $client->{'api_client'};
    }
    if (ref($client) && defined $client->{'api_client'}) {
        return $client->{'api_client'};
    }
    croak("client must be an AsposeCellsCloud::CellsApi or AsposeCellsCloud::ApiClient");
}

sub _source_bytes {
    my ($source) = @_;

    if (ref($source) eq 'SCALAR') {
        return ${$source};
    }
    if (blessed($source) && $source->isa('AsposeCellsCloud::DataSource')) {
        return $source->read_bytes;
    }
    if (ref($source) eq 'GLOB') {
        local $/;
        my $data = <$source>;
        return defined $data ? $data : '';
    }
    if (blessed($source) && $source->can('read')) {
        my $data = $source->read();
        return defined $data ? $data : '';
    }
    croak("unsupported data source: " . (ref($source) || 'scalar'));
}

# Reads any supported source into a byte string.
sub read_source {
    my ($source) = @_;
    croak("data source is required") unless defined $source;

    if (!ref($source)) {
        open(my $fh, '<:raw', $source)
            or croak("cannot open data source '$source': $!");
        local $/;
        my $data = <$fh>;
        close($fh);
        return defined $data ? $data : '';
    }
    return _source_bytes($source);
}

# Returns (path, temp_path_to_unlink_or_undef) for an upload field.  A native
# file path is used as-is; bytes / filehandles are written to a temporary file
# because the generated multipart builder expects a real path.
sub _resolve_source_path {
    my ($source) = @_;
    croak("data source is required") unless defined $source;

    if (!ref($source)) {
        croak("source file not found: $source") unless -e $source;
        return ($source, undef);
    }

    my $bytes = _source_bytes($source);
    my ($fh, $path) = tempfile(
        'cells-facade-XXXXXX',
        TMPDIR => 1,
        UNLINK => 0,
    );
    binmode($fh);
    print {$fh} $bytes;
    close($fh) or croak("cannot write temporary upload file '$path': $!");
    return ($path, $path);
}

sub write_sink {
    my ($sink, $data) = @_;
    $data = '' unless defined $data;
    croak("data sink is required") unless defined $sink;

    if (blessed($sink) && $sink->isa('AsposeCellsCloud::DataSink')) {
        $sink->write_bytes($data);
        return;
    }
    if (ref($sink) eq 'SCALAR') {
        ${$sink} = $data;
        return;
    }
    if (ref($sink) eq 'GLOB') {
        binmode($sink);
        print {$sink} $data;
        return;
    }
    if (blessed($sink) && $sink->can('write')) {
        $sink->write($data);
        return;
    }
    if (!ref($sink)) {
        open(my $fh, '>:raw', $sink)
            or croak("cannot open data sink '$sink': $!");
        print {$fh} $data;
        close($fh);
        return;
    }
    croak("unsupported data sink: " . (ref($sink) || 'scalar'));
}

sub response_bytes {
    my ($body) = @_;
    return defined $body ? $body : '';
}

sub response_json {
    my ($body) = @_;
    return {} unless defined $body && length $body;

    my $data = eval { JSON::decode_json($body) };
    if ($@) {
        croak("invalid JSON response: $@");
    }
    return $data;
}

# Normalizes a WorkbookRef / name string to (name, folder, storage).
sub split_workbook_ref {
    my ($ref) = @_;

    if (blessed($ref) && $ref->isa('AsposeCellsCloud::WorkbookRef')) {
        return ($ref->name, $ref->folder, $ref->storage_name);
    }
    if (!ref($ref)) {
        return ($ref, '', '');
    }
    croak("workbook must be a WorkbookRef or a file name");
}

# Expands a workbook location into request options.
sub workbook_params {
    my ($folder, $storage_name) = @_;
    my @options;
    push @options, common_parameter('folder', $folder)
        if defined($folder) && length $folder;
    push @options, common_parameter('storageName', $storage_name)
        if defined($storage_name) && length $storage_name;
    return \@options;
}

# Builds and executes a generated request.
#
#   execute($client, $request, files => { Spreadsheet => $source })
#
# File fields are resolved to paths (bytes are spooled to temp files) and the
# generated description's form params are corrected from basename keys to the
# real multipart field names.  Inherited extra query parameters are merged in.
sub execute {
    my ($client, $request, %opts) = @_;

    croak("request is required") unless defined $request;
    my $api_client = resolve_api_client($client);

    my $files = $opts{'files'} || {};
    croak("files must be a hash reference") unless ref($files) eq 'HASH';

    my @temps;
    my %form_params;
    for my $field (sort keys %$files) {
        my ($path, $temp) = _resolve_source_path($files->{$field});
        push @temps, $temp if defined $temp;

        my $attribute = AsposeCellsCloud::Internal::Options::_attribute_for(
            $request, $field);
        croak("request " . ref($request) . " has no file field '$field'")
            unless defined $attribute;
        $request->$attribute($path);

        $form_params{$field} = [
            $path,
            basename($path),
            'application/octet-stream',
        ];
    }

    my $http_request = $request->create_http_request('client' => $api_client);

    # The generated Perl request keys uploaded files by basename instead of
    # the multipart form field name.  Replace that broken map with the proper
    # field names (Spreadsheet / datafile).
    $http_request->{'form_params'} = \%form_params if %form_params;

    my $extra_query = $request->{'__facade_query_params'};
    if ($extra_query && ref($extra_query) eq 'HASH') {
        for my $name (keys %$extra_query) {
            my $value = $extra_query->{$name};
            if ($api_client->can('to_query_value')) {
                $value = $api_client->to_query_value($value);
            }
            $http_request->{'query_params'}{$name} = $value;
        }
    }

    my $auth_settings = $opts{'auth_settings'} || [];

    my $body;
    my $ok = eval {
        $body = $api_client->call_api(
            $http_request->{'path'},
            $http_request->{'method'},
            $http_request->{'query_params'},
            $http_request->{'form_params'},
            $http_request->{'header_params'},
            $http_request->{'body'},
            $auth_settings,
        );
        1;
    };
    my $error = $@;

    unlink @temps if @temps;
    die $error unless $ok;

    return $body;
}

1;
