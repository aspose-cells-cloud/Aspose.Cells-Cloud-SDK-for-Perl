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

package AsposeCellsCloud::DataProcessing;

use strict;
use warnings;
use Exporter 'import';

use AsposeCellsCloud::Internal::Options qw(
    common_parameter
    query_parameter
    query_parameters
    raw
    apply_options
);
use AsposeCellsCloud::Internal::Requests qw(load_request_class);
use AsposeCellsCloud::Internal::SdkUtil qw(
    require_arg
    execute
    write_sink
    split_workbook_ref
    workbook_params
);

our @EXPORT_OK = qw(
    import_xml import_json import_csv import_data
    merge_spreadsheet merge_remote_spreadsheet
    split_spreadsheet split_remote_spreadsheet
    insert convert_numeric_data splitter out_format merge_in_one_sheet
    from_ to fonts_location out_path out_storage_name password region
    common_parameter query_parameter query_parameters raw
);

# --- Options ---------------------------------------------------------------

sub insert             { return common_parameter('insert', $_[0]); }
sub convert_numeric_data { return common_parameter('convertNumericData', $_[0]); }
sub splitter           { return common_parameter('splitter', $_[0]); }
sub out_format         { return common_parameter('outFormat', $_[0]); }
sub merge_in_one_sheet { return common_parameter('mergeInOneSheet', $_[0]); }
sub from_              { return common_parameter('from', $_[0]); }
sub to                 { return common_parameter('to', $_[0]); }
sub fonts_location     { return common_parameter('fontsLocation', $_[0]); }
sub out_path           { return common_parameter('outPath', $_[0]); }
sub out_storage_name   { return common_parameter('outStorageName', $_[0]); }
sub password           { return common_parameter('password', $_[0]); }
sub region             { return common_parameter('region', $_[0]); }

# --- Imports ---------------------------------------------------------------

sub _import {
    my ($client, $operation, $datafile, $template, $sink,
        $worksheet, $startcell, $options) = @_;

    require_arg($worksheet, "worksheet is required");
    require_arg($startcell, "start cell is required");

    my $request_class = load_request_class($operation);
    my $request = $request_class->new(
        worksheet => $worksheet,
        startcell => $startcell,
    );
    apply_options($request, $options);

    my $body = execute($client, $request, files => {
        datafile    => $datafile,
        Spreadsheet => $template,
    });
    write_sink($sink, $body);
    return;
}

sub import_xml {
    return _import($_[0], 'ImportXMLDataIntoSpreadsheet',
        $_[1], $_[2], $_[3], $_[4], $_[5], $_[6]);
}

sub import_json {
    return _import($_[0], 'ImportJSONDataIntoSpreadsheet',
        $_[1], $_[2], $_[3], $_[4], $_[5], $_[6]);
}

sub import_csv {
    return _import($_[0], 'ImportCSVDataIntoSpreadsheet',
        $_[1], $_[2], $_[3], $_[4], $_[5], $_[6]);
}

sub import_data {
    return _import($_[0], 'ImportDataIntoSpreadsheet',
        $_[1], $_[2], $_[3], $_[4], $_[5], $_[6]);
}

# --- Merge -----------------------------------------------------------------

sub merge_spreadsheet {
    my ($client, $src, $sink, $options) = @_;

    my $request_class = load_request_class('MergeSpreadsheets');
    my $request = $request_class->new();
    apply_options($request, $options);

    my $body = execute($client, $request,
        files => { Spreadsheet => $src });
    write_sink($sink, $body);
    return;
}

sub merge_remote_spreadsheet {
    my ($client, $ref, $merged_spreadsheet, $sink, $options) = @_;
    my ($name, $folder, $storage_name) = split_workbook_ref($ref);
    require_arg($name, "workbook name is required");
    require_arg($merged_spreadsheet, "merged spreadsheet name is required");

    my $request_class = load_request_class('MergeRemoteSpreadsheet');
    my $request = $request_class->new(
        mergedSpreadsheet => $merged_spreadsheet,
        name              => $name,
    );
    apply_options($request, workbook_params($folder, $storage_name));
    apply_options($request, $options);

    my $body = execute($client, $request);
    write_sink($sink, $body);
    return;
}

# --- Split -----------------------------------------------------------------

sub split_spreadsheet {
    my ($client, $src, $sink, $options) = @_;

    my $request_class = load_request_class('SplitSpreadsheet');
    my $request = $request_class->new();
    apply_options($request, $options);

    my $body = execute($client, $request,
        files => { Spreadsheet => $src });
    write_sink($sink, $body);
    return;
}

sub split_remote_spreadsheet {
    my ($client, $ref, $out_path, $options) = @_;
    my ($name, $folder, $storage_name) = split_workbook_ref($ref);
    require_arg($name, "workbook name is required");
    require_arg($out_path, "out_path is required");

    my $request_class = load_request_class('SplitRemoteSpreadsheet');
    my $request = $request_class->new(name => $name);
    apply_options($request, workbook_params($folder, $storage_name));
    apply_options($request, [common_parameter('outPath', $out_path)]);
    apply_options($request, $options);

    return execute($client, $request);
}

1;
