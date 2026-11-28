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

package AsposeCellsCloud::DataCleansing;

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
use AsposeCellsCloud::Internal::SdkUtil qw(execute write_sink);

our @EXPORT_OK = qw(
    remove_blank_rows remove_blank_columns remove_blank_worksheets
    remove_duplicates
    worksheet range_ range table out_path out_storage_name password region
    common_parameter query_parameter query_parameters raw
);

# --- Options ---------------------------------------------------------------

sub worksheet    { return common_parameter('worksheet', $_[0]); }
sub range_       { return common_parameter('range', $_[0]); }
sub range        { return common_parameter('range', $_[0]); }
sub table        { return common_parameter('table', $_[0]); }
sub out_path     { return common_parameter('outPath', $_[0]); }
sub out_storage_name { return common_parameter('outStorageName', $_[0]); }
sub password     { return common_parameter('password', $_[0]); }
sub region       { return common_parameter('region', $_[0]); }

# --- Operations ------------------------------------------------------------

sub _clean {
    my ($client, $src, $sink, $operation, $options) = @_;

    my $request_class = load_request_class($operation);
    my $request = $request_class->new();
    apply_options($request, $options);

    my $body = execute($client, $request,
        files => { Spreadsheet => $src });
    write_sink($sink, $body);
    return;
}

sub remove_blank_rows {
    return _clean($_[0], $_[1], $_[2], 'RemoveSpreadsheetBlankRows', $_[3]);
}

sub remove_blank_columns {
    return _clean($_[0], $_[1], $_[2], 'RemoveSpreadsheetBlankColumns', $_[3]);
}

sub remove_blank_worksheets {
    return _clean($_[0], $_[1], $_[2], 'RemoveSpreadsheetBlankWorksheets', $_[3]);
}

sub remove_duplicates {
    return _clean($_[0], $_[1], $_[2], 'RemoveDuplicates', $_[3]);
}

1;
