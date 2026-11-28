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

package AsposeCellsCloud::Converter;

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

use constant {
    FORMAT_XLSX => 'xlsx',
    FORMAT_XLS  => 'xls',
    FORMAT_XLSB => 'xlsb',
    FORMAT_ODS  => 'ods',
    FORMAT_PDF  => 'pdf',
    FORMAT_CSV  => 'csv',
    FORMAT_TSV  => 'tsv',
    FORMAT_JSON => 'json',
    FORMAT_HTML => 'html',
    FORMAT_XML  => 'xml',
    FORMAT_MD   => 'md',
    FORMAT_SVG  => 'svg',
    FORMAT_PNG  => 'png',
    FORMAT_JPEG => 'jpeg',
    FORMAT_DOCX => 'docx',
    FORMAT_PPTX => 'pptx',
    FORMAT_SQL  => 'sql',
    FORMAT_TXT  => 'txt',
};

our @EXPORT_OK = qw(
    FORMAT_XLSX FORMAT_XLS FORMAT_XLSB FORMAT_ODS FORMAT_PDF FORMAT_CSV
    FORMAT_TSV FORMAT_JSON FORMAT_HTML FORMAT_XML FORMAT_MD FORMAT_SVG
    FORMAT_PNG FORMAT_JPEG FORMAT_DOCX FORMAT_PPTX FORMAT_SQL FORMAT_TXT
    convert convert_to_pdf convert_to_csv convert_to_json convert_to_html
    convert_to_xlsx convert_to_png convert_to_docx convert_to_sql
    workbook workbook_export worksheet worksheet_export
    password region fonts_location out_path out_storage_name storage_name
    folder auto_rows_fit auto_columns_fit check_excel_restriction
    one_page_per_sheet save_options
    common_parameter query_parameter query_parameters raw
);

# --- Options ---------------------------------------------------------------

sub password            { return common_parameter('password', $_[0]); }
sub region              { return common_parameter('region', $_[0]); }
sub fonts_location      { return common_parameter('FontsLocation', $_[0]); }
sub out_path            { return common_parameter('outPath', $_[0]); }
sub out_storage_name    { return common_parameter('outStorageName', $_[0]); }
sub storage_name        { return common_parameter('storageName', $_[0]); }
sub folder              { return common_parameter('folder', $_[0]); }
sub auto_rows_fit       { return common_parameter('AutoRowsFit', $_[0]); }
sub auto_columns_fit    { return common_parameter('AutoColumnsFit', $_[0]); }

# These spec options have no dedicated slot on the v4 request; they travel as
# implicit query parameters (matching the Python pilot).
sub check_excel_restriction {
    return query_parameter('checkExcelRestriction', $_[0]);
}
sub one_page_per_sheet {
    return query_parameter('onePagePerSheet', $_[0]);
}
sub save_options {
    return AsposeCellsCloud::Internal::Options::save_options($_[0]);
}

# --- Conversion ------------------------------------------------------------

# Converts a local spreadsheet to $format and writes the result to $sink.
sub convert {
    my ($client, $src, $sink, $format, $options) = @_;
    require_arg($format, "format is required");

    my $request_class = load_request_class('ConvertSpreadsheet');
    my $request = $request_class->new(format => $format);
    apply_options($request, $options);

    my $body = execute($client, $request,
        files => { Spreadsheet => $src });
    write_sink($sink, $body);
    return;
}

sub convert_to_pdf {
    return convert($_[0], $_[1], $_[2], FORMAT_PDF, $_[3]);
}
sub convert_to_csv {
    return convert($_[0], $_[1], $_[2], FORMAT_CSV, $_[3]);
}
sub convert_to_json {
    return convert($_[0], $_[1], $_[2], FORMAT_JSON, $_[3]);
}
sub convert_to_html {
    return convert($_[0], $_[1], $_[2], FORMAT_HTML, $_[3]);
}
sub convert_to_xlsx {
    return convert($_[0], $_[1], $_[2], FORMAT_XLSX, $_[3]);
}
sub convert_to_png {
    return convert($_[0], $_[1], $_[2], FORMAT_PNG, $_[3]);
}
sub convert_to_docx {
    return convert($_[0], $_[1], $_[2], FORMAT_DOCX, $_[3]);
}
sub convert_to_sql {
    return convert($_[0], $_[1], $_[2], FORMAT_SQL, $_[3]);
}

# --- Cloud exports ---------------------------------------------------------

# Exports a cloud workbook to $format and writes the result to $sink.
sub workbook {
    my ($client, $ref, $sink, $format, $options) = @_;
    my ($name, $folder, $storage_name) = split_workbook_ref($ref);
    require_arg($name, "workbook name is required");
    require_arg($format, "format is required");

    my $request_class = load_request_class('ExportSpreadsheetAsFormat');
    my $request = $request_class->new(format => $format, name => $name);
    apply_options($request, workbook_params($folder, $storage_name));
    apply_options($request, $options);

    my $body = execute($client, $request);
    write_sink($sink, $body);
    return;
}

# Exports one worksheet of a cloud workbook to $format.
sub worksheet {
    my ($client, $ref, $worksheet_name, $sink, $format, $options) = @_;
    my ($name, $folder, $storage_name) = split_workbook_ref($ref);
    require_arg($name, "workbook name is required");
    require_arg($worksheet_name, "worksheet name is required");
    require_arg($format, "format is required");

    my $request_class = load_request_class('ExportWorksheetAsFormat');
    my $request = $request_class->new(
        format    => $format,
        name      => $name,
        worksheet => $worksheet_name,
    );
    apply_options($request, workbook_params($folder, $storage_name));
    apply_options($request, $options);

    my $body = execute($client, $request);
    write_sink($sink, $body);
    return;
}

# Aliases matching the Go facade names.
sub workbook_export  { return workbook(@_); }
sub worksheet_export { return worksheet(@_); }

1;
