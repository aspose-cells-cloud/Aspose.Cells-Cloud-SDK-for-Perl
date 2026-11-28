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

package AsposeCellsCloud::Request::ExportPageAsFormatRequest;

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
# ExportPageAsFormatRequest.name : (Required) The name of the workbook file to be retrieved.
# ExportPageAsFormatRequest.worksheet : worksheet name
# ExportPageAsFormatRequest.index : worksheet page index(print page index).
# ExportPageAsFormatRequest.format : (Required) The desired format (e.g., "png", "Pdf", "svg").
# ExportPageAsFormatRequest.folder : (Optional) The folder path where the workbook is stored. The default is null.
# ExportPageAsFormatRequest.storageName : (Optional) The name of the storage if using custom cloud storage. Use default storage if omitted.
# ExportPageAsFormatRequest.outPath : (Optional) The folder path where the workbook is stored. The default is null.
# ExportPageAsFormatRequest.outStorageName : Output file Storage Name.
# ExportPageAsFormatRequest.fontsLocation : Use Custom fonts.
# ExportPageAsFormatRequest.AutoRowsFit : (Optional) Autofits all rows in worksheets.
# ExportPageAsFormatRequest.AutoColumnsFit : (Optional) Autofits all columns in worksheets.
# ExportPageAsFormatRequest.region : Spreadsheet region/language setting (e.g., `en-US`, `fr-FR`). Influences number formatting, date parsing, and locale‑specific behavior.
# ExportPageAsFormatRequest.password : The password for opening spreadsheet file.

{
    my $params = {
        'client' => {
            data_type => 'ApiClient',
            description => 'API Client.',
            required => '0',
        },
    };
    __PACKAGE__->method_documentation->{'export_page_as_format'} = {
        summary => 'Converts the worksheet page of spreadsheet in cloud storage to the specified format.',
        params => $params,
        returns => 'File',
    };
}

# Build the HTTP request description without performing any I/O.
# Returns { method, path, query_params, header_params, form_params, body }.
sub create_http_request {
    my ($self, %args) = @_;

    my $client = $args{'client'};

    # verify the required parameter 'name' is set
    unless (defined $self->name) {
        croak("Missing the required parameter 'name' when calling export_page_as_format");
    }
    # verify the required parameter 'worksheet' is set
    unless (defined $self->worksheet) {
        croak("Missing the required parameter 'worksheet' when calling export_page_as_format");
    }
    # verify the required parameter 'index' is set
    unless (defined $self->index) {
        croak("Missing the required parameter 'index' when calling export_page_as_format");
    }
    # verify the required parameter 'format' is set
    unless (defined $self->format) {
        croak("Missing the required parameter 'format' when calling export_page_as_format");
    }

    # parse inputs
    my $_resource_path = 'v4.0/cells/{name}/worksheets/{worksheet}/pages/{index}';
    my $_method = 'GET';
    my $query_params = {};
    my $header_params = {};
    my $form_params = {};
    my $_body_data;

    my $_header_accept = $client->select_header_accept('application/json');
    if ($_header_accept) {
        $header_params->{'Accept'} = $_header_accept;
    }
    $header_params->{'Content-Type'} = $client->select_header_content_type('application/json');

    if (defined $self->name) {
        my $_base_variable = "{" . "name" . "}";
        my $_base_value = $client->to_path_value($self->name);
        $_resource_path =~ s/\Q$_base_variable\E/$_base_value/g;
    }
    if (defined $self->worksheet) {
        my $_base_variable = "{" . "worksheet" . "}";
        my $_base_value = $client->to_path_value($self->worksheet);
        $_resource_path =~ s/\Q$_base_variable\E/$_base_value/g;
    }
    if (defined $self->index) {
        my $_base_variable = "{" . "index" . "}";
        my $_base_value = $client->to_path_value($self->index);
        $_resource_path =~ s/\Q$_base_variable\E/$_base_value/g;
    }

    if (defined $self->format) {
        $query_params->{'format'} = $client->to_query_value($self->format);
    }
    if (defined $self->folder) {
        $query_params->{'folder'} = $client->to_query_value($self->folder);
    }
    if (defined $self->storage_name) {
        $query_params->{'storageName'} = $client->to_query_value($self->storage_name);
    }
    if (defined $self->out_path) {
        $query_params->{'outPath'} = $client->to_query_value($self->out_path);
    }
    if (defined $self->out_storage_name) {
        $query_params->{'outStorageName'} = $client->to_query_value($self->out_storage_name);
    }
    if (defined $self->fonts_location) {
        $query_params->{'fontsLocation'} = $client->to_query_value($self->fonts_location);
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
    description => 'Converts the worksheet page of spreadsheet in cloud storage to the specified format.',
    class => 'ExportPageAsFormatRequest',
    required => ['name', 'worksheet', 'index', 'format'],
});

__PACKAGE__->method_documentation({
    'name' => {
        datatype => 'string',
        base_name => 'name',
        description => '(Required) The name of the workbook file to be retrieved.',
        format => '',
        read_only => '',
    },
    'worksheet' => {
        datatype => 'string',
        base_name => 'worksheet',
        description => 'worksheet name',
        format => '',
        read_only => '',
    },
    'index' => {
        datatype => 'int',
        base_name => 'index',
        description => 'worksheet page index(print page index).',
        format => '',
        read_only => '',
    },
    'format' => {
        datatype => 'string',
        base_name => 'format',
        description => '(Required) The desired format (e.g., "png", "Pdf", "svg").',
        format => '',
        read_only => '',
    },
    'folder' => {
        datatype => 'string',
        base_name => 'folder',
        description => '(Optional) The folder path where the workbook is stored. The default is null.',
        format => '',
        read_only => '',
    },
    'storage_name' => {
        datatype => 'string',
        base_name => 'storageName',
        description => '(Optional) The name of the storage if using custom cloud storage. Use default storage if omitted.',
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
    'fonts_location' => {
        datatype => 'string',
        base_name => 'fontsLocation',
        description => 'Use Custom fonts.',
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
    'name' => 'name',
    'worksheet' => 'worksheet',
    'index' => 'index',
    'format' => 'format',
    'folder' => 'folder',
    'storage_name' => 'storageName',
    'out_path' => 'outPath',
    'out_storage_name' => 'outStorageName',
    'fonts_location' => 'fontsLocation',
    'auto_rows_fit' => 'AutoRowsFit',
    'auto_columns_fit' => 'AutoColumnsFit',
    'region' => 'region',
    'password' => 'password',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
