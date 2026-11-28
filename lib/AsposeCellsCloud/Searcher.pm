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

package AsposeCellsCloud::Searcher;

use strict;
use warnings;
use Carp qw(croak);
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
    response_json
    split_workbook_ref
    workbook_params
);

our @EXPORT_OK = qw(
    search replace search_worksheet search_range
    replace_workbook replace_worksheet replace_range
    worksheet cell_area ignoring_case password region folder storage_name
    common_parameter query_parameter query_parameters raw
);

# --- Options ---------------------------------------------------------------

sub worksheet     { return common_parameter('worksheet', $_[0]); }
sub cell_area     { return common_parameter('cellArea', $_[0]); }
sub ignoring_case { return common_parameter('ignoringCase', $_[0]); }
sub password      { return common_parameter('password', $_[0]); }
sub region        { return common_parameter('region', $_[0]); }
sub folder        { return common_parameter('folder', $_[0]); }
sub storage_name  { return common_parameter('storageName', $_[0]); }

# Decodes {"TextItems":[{"Content":..,"Worksheet":..,"Position":..}]} into an
# array reference of hash references with text/worksheet/position keys.
sub _decode_text_items {
    my ($body) = @_;

    my $payload = response_json($body);
    return [] unless defined($payload) && ref($payload) eq 'HASH';

    my $items = $payload->{'TextItems'};
    return [] unless ref($items) eq 'ARRAY';

    my @decoded = map {
        {
            text      => defined $_->{'Content'}   ? $_->{'Content'}   : '',
            worksheet => defined $_->{'Worksheet'} ? $_->{'Worksheet'} : '',
            position  => defined $_->{'Position'}  ? $_->{'Position'}  : '',
        }
    } @$items;
    return \@decoded;
}

# --- Local spreadsheet -----------------------------------------------------

# Searches a local spreadsheet for $text within $worksheet.
sub search {
    my ($client, $src, $worksheet, $text, $options) = @_;
    require_arg($worksheet, "worksheet is required");
    require_arg($text, "text is required");

    my $request_class = load_request_class('SearchSpreadsheetContent');
    my $request = $request_class->new(searchText => $text);
    apply_options($request, [common_parameter('worksheet', $worksheet)]);
    apply_options($request, $options);

    my $body = execute($client, $request,
        files => { Spreadsheet => $src });
    return _decode_text_items($body);
}

# Replaces text in a local spreadsheet and writes the result to $sink.
sub replace {
    my ($client, $src, $sink, $old_value, $new_value, $options) = @_;

    my $request_class = load_request_class('ReplaceSpreadsheetContent');
    my $request = $request_class->new(
        replaceText => $new_value,
        searchText  => $old_value,
    );
    apply_options($request, $options);

    my $body = execute($client, $request,
        files => { Spreadsheet => $src });
    write_sink($sink, $body);
    return;
}

# --- Cloud workbook --------------------------------------------------------

# Searches text in a worksheet of a cloud workbook.
sub search_worksheet {
    my ($client, $ref, $worksheet, $text, $options) = @_;
    my ($name, $folder, $storage_name) = split_workbook_ref($ref);
    require_arg($name && $worksheet && $text,
        "workbook name, worksheet and text are required");

    my $request_class = load_request_class('SearchContentInRemoteWorksheet');
    my $request = $request_class->new(
        name       => $name,
        searchText => $text,
        worksheet  => $worksheet,
    );
    apply_options($request, workbook_params($folder, $storage_name));
    apply_options($request, $options);

    my $body = execute($client, $request);
    return _decode_text_items($body);
}

# Searches text in a cell range of a cloud worksheet.
sub search_range {
    my ($client, $ref, $worksheet, $cell_area, $text, $options) = @_;
    my ($name, $folder, $storage_name) = split_workbook_ref($ref);
    require_arg($name && $worksheet && $cell_area && $text,
        "workbook name, worksheet, cell area and text are required");

    my $request_class = load_request_class('SearchContentInRemoteRange');
    my $request = $request_class->new(
        cellArea   => $cell_area,
        name       => $name,
        searchText => $text,
        worksheet  => $worksheet,
    );
    apply_options($request, workbook_params($folder, $storage_name));
    apply_options($request, $options);

    my $body = execute($client, $request);
    return _decode_text_items($body);
}

# Replaces text in a cloud workbook in place.
sub replace_workbook {
    my ($client, $ref, $old_value, $new_value, $options) = @_;
    my ($name, $folder, $storage_name) = split_workbook_ref($ref);
    require_arg($name && $old_value && $new_value,
        "workbook name, old value and new value are required");

    my $request_class = load_request_class('ReplaceContentInRemoteSpreadsheet');
    my $request = $request_class->new(
        name        => $name,
        replaceText => $new_value,
        searchText  => $old_value,
    );
    apply_options($request, workbook_params($folder, $storage_name));
    apply_options($request, $options);
    execute($client, $request);
    return;
}

# Replaces text in a worksheet of a cloud workbook in place.
sub replace_worksheet {
    my ($client, $ref, $worksheet, $old_value, $new_value, $options) = @_;
    my ($name, $folder, $storage_name) = split_workbook_ref($ref);
    require_arg($name && $worksheet && $old_value && $new_value,
        "workbook name, worksheet, old value and new value are required");

    my $request_class = load_request_class('ReplaceContentInRemoteWorksheet');
    my $request = $request_class->new(
        name        => $name,
        replaceText => $new_value,
        searchText  => $old_value,
        worksheet   => $worksheet,
    );
    apply_options($request, workbook_params($folder, $storage_name));
    apply_options($request, $options);
    execute($client, $request);
    return;
}

# Replaces text in a cell range of a cloud worksheet in place.
sub replace_range {
    my ($client, $ref, $worksheet, $cell_area, $old_value, $new_value, $options) = @_;
    my ($name, $folder, $storage_name) = split_workbook_ref($ref);
    require_arg($name && $worksheet && $cell_area && $old_value && $new_value,
        "workbook name, worksheet, cell area, old value and new value are required");

    my $request_class = load_request_class('ReplaceContentInRemoteRange');
    my $request = $request_class->new(
        cellArea    => $cell_area,
        name        => $name,
        replaceText => $new_value,
        searchText  => $old_value,
        worksheet   => $worksheet,
    );
    apply_options($request, workbook_params($folder, $storage_name));
    apply_options($request, $options);
    execute($client, $request);
    return;
}

1;
