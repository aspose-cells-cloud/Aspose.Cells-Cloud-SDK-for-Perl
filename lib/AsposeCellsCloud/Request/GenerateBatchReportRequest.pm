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

package AsposeCellsCloud::Request::GenerateBatchReportRequest;

require 5.6.0;
use strict;
use warnings;
use utf8;
use JSON;
use Data::Dumper;
use Module::Runtime qw(use_module);
use Log::Any qw($log);
use Date::Parse;
use DateTime;
use File::Basename;
use Carp qw(croak);

use base ("Class::Accessor", "Class::Data::Inheritable");

__PACKAGE__->mk_classdata('attribute_map' => {});
__PACKAGE__->mk_classdata('method_documentation' => {});
__PACKAGE__->mk_classdata('class_documentation' => {});

# new object
sub new {
    my ($class, %args) = @_;

    my $self = bless {}, $class;

    foreach my $attribute (keys %{$class->attribute_map}) {
        my $args_key = $class->attribute_map->{$attribute};
        $self->$attribute($args{$args_key});
    }

    return $self;
}

# Run Operation Request
# GenerateBatchReportRequest.data : Report data: a JSON string or a JSON file containing a single object, an array of objects, or the { ReportObjectName, ReportDatas } envelope.
# GenerateBatchReportRequest.template : Upload report template file: an Excel workbook containing smart markers (e.g., &=Data.FieldName).
# GenerateBatchReportRequest.format : The output format of every generated report (default: xlsx).
# GenerateBatchReportRequest.mode : Output mode: files (one file per record), sheets (one worksheet per record) or single (all records in one worksheet).
# GenerateBatchReportRequest.zipOutput : Pack per-record files into a single ZIP archive (files mode only).
# GenerateBatchReportRequest.reportObjectName : The Smart Marker data source name; inferred from the template when omitted.
# GenerateBatchReportRequest.filename : File name template with ${Field} / {Field} placeholders.
# GenerateBatchReportRequest.sheetName : Worksheet name template with ${Field} / {Field} placeholders (sheets/single modes).
# GenerateBatchReportRequest.outPath : (Optional) The folder path where the workbook is stored. The default is null.
# GenerateBatchReportRequest.outStorageName : Output file Storage Name.
# GenerateBatchReportRequest.AutoRowsFit : (Optional) Autofits all rows in worksheets.
# GenerateBatchReportRequest.AutoColumnsFit : (Optional) Autofits all columns in worksheets.
# GenerateBatchReportRequest.region : Spreadsheet region/language setting (e.g., `en-US`, `fr-FR`). Influences number formatting, date parsing, and locale‑specific behavior.
# GenerateBatchReportRequest.password : The password for opening spreadsheet file.

{
    my $params = {
        'client' => {
            data_type => 'ApiClient',
            description => 'API Client.',
            required => '0',
        },
    };
    __PACKAGE__->method_documentation->{'generate_batch_report'} = {
        summary => 'Generates a batch of reports from one Smart Marker template and a JSON array of records.',
        params => $params,
        returns => 'File',
    };
}

# Build the HTTP request description without performing any I/O.
# Returns { method, path, query_params, header_params, form_params, body }.
sub create_http_request {
    my ($self, %args) = @_;

    my $client = $args{'client'};

    # verify the required parameter 'data' is set
    unless (defined $self->data) {
        croak("Missing the required parameter 'data' when calling generate_batch_report");
    }
    # verify the required parameter 'template' is set
    unless (defined $self->template) {
        croak("Missing the required parameter 'template' when calling generate_batch_report");
    }

    # parse inputs
    my $_resource_path = 'v4.0/cells/report/generate/batch';
    my $_method = 'PUT';
    my $query_params = {};
    my $header_params = {};
    my $form_params = {};
    my $_body_data;

    my $_header_accept = $client->select_header_accept('application/json');
    if ($_header_accept) {
        $header_params->{'Accept'} = $_header_accept;
    }
    $header_params->{'Content-Type'} = $client->select_header_content_type('multipart/form-data');

    if (defined $self->format) {
        $query_params->{'format'} = $client->to_query_value($self->format);
    }
    if (defined $self->mode) {
        $query_params->{'mode'} = $client->to_query_value($self->mode);
    }
    if (defined $self->zip_output) {
        $query_params->{'zipOutput'} = $client->to_query_value($self->zip_output);
    }
    if (defined $self->report_object_name) {
        $query_params->{'reportObjectName'} = $client->to_query_value($self->report_object_name);
    }
    if (defined $self->filename) {
        $query_params->{'filename'} = $client->to_query_value($self->filename);
    }
    if (defined $self->sheet_name) {
        $query_params->{'sheetName'} = $client->to_query_value($self->sheet_name);
    }
    if (defined $self->out_path) {
        $query_params->{'outPath'} = $client->to_query_value($self->out_path);
    }
    if (defined $self->out_storage_name) {
        $query_params->{'outStorageName'} = $client->to_query_value($self->out_storage_name);
    }
    if (defined $self->auto_rows_fit) {
        $query_params->{'AutoRowsFit'} = $client->to_query_value($self->auto_rows_fit);
    }
    if (defined $self->auto_columns_fit) {
        $query_params->{'AutoColumnsFit'} = $client->to_query_value($self->auto_columns_fit);
    }
    if (defined $self->region) {
        $query_params->{'region'} = $client->to_query_value($self->region);
    }
    if (defined $self->password) {
        $query_params->{'password'} = $client->to_query_value($self->password);
    }

    if (defined $self->data) {
        $form_params->{basename($self->data)} = [$self->data, basename($self->data), 'application/octet-stream'];
    }
    if (defined $self->template) {
        $form_params->{basename($self->template)} = [$self->template, basename($self->template), 'application/octet-stream'];
    }

    return {
        method => $_method,
        path => $_resource_path,
        query_params => $query_params,
        header_params => $header_params,
        form_params => $form_params,
        body => $_body_data,
    };
}

# Run the operation through the given API client and return the response.
sub run_http_request {
    my ($self, %args) = @_;

    my $client = $args{'client'};
    my $http_request = $self->create_http_request('client' => $client);

    # authentication setting, if any
    my $auth_settings = [qw()];

    # make the API Call
    my $response = $client->call_api(
        $http_request->{path},
        $http_request->{method},
        $http_request->{query_params},
        $http_request->{form_params},
        $http_request->{header_params},
        $http_request->{body},
        $auth_settings,
    );
    return $response;
}

__PACKAGE__->class_documentation({
    description => 'Generates a batch of reports from one Smart Marker template and a JSON array of records.',
    class => 'GenerateBatchReportRequest',
    required => ['data', 'template'],
});

__PACKAGE__->method_documentation({
    'data' => {
        datatype => 'File',
        base_name => 'data',
        description => 'Report data: a JSON string or a JSON file containing a single object, an array of objects, or the { ReportObjectName, ReportDatas } envelope.',
        format => '',
        read_only => '',
    },
    'template' => {
        datatype => 'File',
        base_name => 'template',
        description => 'Upload report template file: an Excel workbook containing smart markers (e.g., &=Data.FieldName).',
        format => '',
        read_only => '',
    },
    'format' => {
        datatype => 'string',
        base_name => 'format',
        description => 'The output format of every generated report (default: xlsx).',
        format => '',
        read_only => '',
    },
    'mode' => {
        datatype => 'string',
        base_name => 'mode',
        description => 'Output mode: files (one file per record), sheets (one worksheet per record) or single (all records in one worksheet).',
        format => '',
        read_only => '',
    },
    'zip_output' => {
        datatype => 'boolean',
        base_name => 'zipOutput',
        description => 'Pack per-record files into a single ZIP archive (files mode only).',
        format => '',
        read_only => '',
    },
    'report_object_name' => {
        datatype => 'string',
        base_name => 'reportObjectName',
        description => 'The Smart Marker data source name; inferred from the template when omitted.',
        format => '',
        read_only => '',
    },
    'filename' => {
        datatype => 'string',
        base_name => 'filename',
        description => 'File name template with ${Field} / {Field} placeholders.',
        format => '',
        read_only => '',
    },
    'sheet_name' => {
        datatype => 'string',
        base_name => 'sheetName',
        description => 'Worksheet name template with ${Field} / {Field} placeholders (sheets/single modes).',
        format => '',
        read_only => '',
    },
    'out_path' => {
        datatype => 'string',
        base_name => 'outPath',
        description => '(Optional) The folder path where the workbook is stored. The default is null.',
        format => '',
        read_only => '',
    },
    'out_storage_name' => {
        datatype => 'string',
        base_name => 'outStorageName',
        description => 'Output file Storage Name.',
        format => '',
        read_only => '',
    },
    'auto_rows_fit' => {
        datatype => 'boolean',
        base_name => 'AutoRowsFit',
        description => '(Optional) Autofits all rows in worksheets.',
        format => '',
        read_only => '',
    },
    'auto_columns_fit' => {
        datatype => 'boolean',
        base_name => 'AutoColumnsFit',
        description => '(Optional) Autofits all columns in worksheets.',
        format => '',
        read_only => '',
    },
    'region' => {
        datatype => 'string',
        base_name => 'region',
        description => 'Spreadsheet region/language setting (e.g., `en-US`, `fr-FR`). Influences number formatting, date parsing, and locale‑specific behavior.',
        format => '',
        read_only => '',
    },
    'password' => {
        datatype => 'string',
        base_name => 'password',
        description => 'The password for opening spreadsheet file.',
        format => '',
        read_only => '',
    },
});

__PACKAGE__->attribute_map({
    'data' => 'data',
    'template' => 'template',
    'format' => 'format',
    'mode' => 'mode',
    'zip_output' => 'zipOutput',
    'report_object_name' => 'reportObjectName',
    'filename' => 'filename',
    'sheet_name' => 'sheetName',
    'out_path' => 'outPath',
    'out_storage_name' => 'outStorageName',
    'auto_rows_fit' => 'AutoRowsFit',
    'auto_columns_fit' => 'AutoColumnsFit',
    'region' => 'region',
    'password' => 'password',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
