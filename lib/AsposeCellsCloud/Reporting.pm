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

package AsposeCellsCloud::Reporting;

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
    report_analysis summarize aggregate_by_color math_calculate
    calculate_formula categorize_spreadsheet
    worksheet range_ range operation color_position sheet_name
    new_column_name password region
    common_parameter query_parameter query_parameters raw
);

# --- Options ---------------------------------------------------------------

sub worksheet     { return common_parameter('worksheet', $_[0]); }
sub range_        { return common_parameter('range', $_[0]); }
sub range         { return common_parameter('range', $_[0]); }
sub operation     { return common_parameter('operation', $_[0]); }
sub color_position { return common_parameter('colorPosition', $_[0]); }
sub sheet_name    { return common_parameter('sheetName', $_[0]); }
sub new_column_name { return common_parameter('newColumnName', $_[0]); }
sub password      { return common_parameter('password', $_[0]); }
sub region        { return common_parameter('region', $_[0]); }

# --- Operations ------------------------------------------------------------

# Runs an AI report analysis and returns the raw response (markdown text).
sub report_analysis {
    my ($client, $src, $options) = @_;

    my $request_class = load_request_class('ReportAIAnalysis');
    my $request = $request_class->new();
    apply_options($request, $options);

    return execute($client, $request, files => { Spreadsheet => $src });
}

# Generates an AI summary and writes the markdown text to $sink.
sub summarize {
    my ($client, $src, $sink, $options) = @_;

    my $request_class = load_request_class('SummarizeSpreadsheet');
    my $request = $request_class->new();
    apply_options($request, $options);

    my $body = execute($client, $request,
        files => { Spreadsheet => $src });
    write_sink($sink, $body);
    return;
}

# Aggregates cells by color and returns the raw response.
sub aggregate_by_color {
    my ($client, $src, $options) = @_;

    my $request_class = load_request_class('AggregateCellsByColor');
    my $request = $request_class->new();
    apply_options($request, $options);

    return execute($client, $request, files => { Spreadsheet => $src });
}

# Runs a math calculation over $value and returns the raw response.
sub math_calculate {
    my ($client, $src, $operation, $value, $options) = @_;

    my $request_class = load_request_class('MathCalculate');
    my $request = $request_class->new(
        operation => $operation,
        value     => $value,
    );
    apply_options($request, $options);

    return execute($client, $request, files => { Spreadsheet => $src });
}

# Evaluates a formula against a worksheet and returns the raw response.
sub calculate_formula {
    my ($client, $src, $worksheet, $formula, $options) = @_;

    my $request_class = load_request_class('CalculationFormula');
    my $request = $request_class->new(
        formula   => $formula,
        worksheet => $worksheet,
    );
    apply_options($request, $options);

    return execute($client, $request, files => { Spreadsheet => $src });
}

# Classifies a column into logical groups and returns the raw response.
sub categorize_spreadsheet {
    my ($client, $src, $target_column, $options) = @_;

    my $request_class = load_request_class('CategorizeSpreadsheet');
    my $request = $request_class->new(targetColumn => $target_column);
    apply_options($request, $options);

    return execute($client, $request, files => { Spreadsheet => $src });
}

1;
