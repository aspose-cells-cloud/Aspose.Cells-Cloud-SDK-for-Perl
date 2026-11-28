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

package AsposeCellsCloud::Editor;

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
);

our @EXPORT_OK = qw(
    Worksheet
    add_worksheet delete_worksheet rename_worksheet move_worksheet
    list_worksheets create_spreadsheet
    position sheet_type template format out_path out_storage_name password region
    common_parameter query_parameter query_parameters raw
);

# --- Worksheet value type --------------------------------------------------

package AsposeCellsCloud::Editor::Worksheet;

use strict;
use warnings;
use Carp qw(croak);

sub new {
    my ($class, %args) = @_;
    return bless {
        name => defined $args{'name'} ? $args{'name'} : '',
        type => defined $args{'type'} ? $args{'type'} : '',
    }, $class;
}

sub name { $_[0]->{'name'} }
sub type { $_[0]->{'type'} }

# Convenience constructor exported as Worksheet(...).
sub Worksheet {
    my (%args) = @_;
    return __PACKAGE__->new(%args);
}

package AsposeCellsCloud::Editor;

use strict;
use warnings;

# Convenience constructor exported as Worksheet(...).
sub Worksheet {
    my (%args) = @_;
    return AsposeCellsCloud::Editor::Worksheet->new(%args);
}

# --- Options ---------------------------------------------------------------

sub position         { return common_parameter('position', $_[0]); }
sub sheet_type       { return common_parameter('sheetType', $_[0]); }
sub template         { return common_parameter('template', $_[0]); }
sub format           { return common_parameter('format', $_[0]); }
sub out_path         { return common_parameter('outPath', $_[0]); }
sub out_storage_name { return common_parameter('outStorageName', $_[0]); }
sub password         { return common_parameter('password', $_[0]); }
sub region           { return common_parameter('region', $_[0]); }

# --- Operations ------------------------------------------------------------

sub add_worksheet {
    my ($client, $src, $sink, $sheet_name, $options) = @_;
    require_arg($sheet_name, "sheet name is required");

    my $request_class = load_request_class('AddWorksheetToSpreadsheet');
    my $request = $request_class->new(sheetName => $sheet_name);
    apply_options($request, $options);

    my $body = execute($client, $request,
        files => { Spreadsheet => $src });
    write_sink($sink, $body);
    return;
}

sub delete_worksheet {
    my ($client, $src, $sink, $sheet_name, $options) = @_;
    require_arg($sheet_name, "sheet name is required");

    my $request_class = load_request_class('DeleteWorksheetFromSpreadsheet');
    my $request = $request_class->new(sheetName => $sheet_name);
    apply_options($request, $options);

    my $body = execute($client, $request,
        files => { Spreadsheet => $src });
    write_sink($sink, $body);
    return;
}

sub rename_worksheet {
    my ($client, $src, $sink, $old_name, $new_name, $options) = @_;
    require_arg($old_name && $new_name, "old and new sheet names are required");

    my $request_class = load_request_class('RenameWorksheetInSpreadsheet');
    my $request = $request_class->new(
        sourceName => $old_name,
        targetName => $new_name,
    );
    apply_options($request, $options);

    my $body = execute($client, $request,
        files => { Spreadsheet => $src });
    write_sink($sink, $body);
    return;
}

sub move_worksheet {
    my ($client, $src, $sink, $worksheet, $position, $options) = @_;
    require_arg($worksheet, "worksheet name is required");

    my $request_class = load_request_class('MoveWorksheetInSpreadsheet');
    my $request = $request_class->new(
        position  => $position,
        worksheet => $worksheet,
    );
    apply_options($request, $options);

    my $body = execute($client, $request,
        files => { Spreadsheet => $src });
    write_sink($sink, $body);
    return;
}

# Returns an array reference of AsposeCellsCloud::Editor::Worksheet objects.
sub list_worksheets {
    my ($client, $src, $options) = @_;

    my $request_class = load_request_class('GetWorksheetsWithLocalSpreadsheet');
    my $request = $request_class->new();
    apply_options($request, $options);

    my $body = execute($client, $request,
        files => { Spreadsheet => $src });
    my $payload = response_json($body);
    $payload = [] unless defined $payload;
    croak("unexpected worksheets response") unless ref($payload) eq 'ARRAY';

    my @worksheets = map {
        'AsposeCellsCloud::Editor::Worksheet'->new(
            name => defined $_->{'WorksheetName'} ? $_->{'WorksheetName'} : '',
            type => defined $_->{'SheetType'}     ? $_->{'SheetType'}     : '',
        )
    } @$payload;
    return \@worksheets;
}

sub create_spreadsheet {
    my ($client, $sink, $options) = @_;

    my $request_class = load_request_class('CreateSpreadsheet');
    my $request = $request_class->new();
    apply_options($request, $options);

    my $body = execute($client, $request);
    write_sink($sink, $body);
    return;
}

1;
