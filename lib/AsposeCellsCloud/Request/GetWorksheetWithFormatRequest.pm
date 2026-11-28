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

package AsposeCellsCloud::Request::GetWorksheetWithFormatRequest;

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
# GetWorksheetWithFormatRequest.name : The file name.
# GetWorksheetWithFormatRequest.sheetName : The worksheet name.
# GetWorksheetWithFormatRequest.format : Export format(CSV/XLS/HTML/MHTML/ODS/PDF/XML/TXT/TIFF/XLSB/XLSM/XLSX/XLTM/XLTX/XPS/PNG/JPG/JPEG/GIF/EMF/BMP/MD[Markdown]/Numbers).
# GetWorksheetWithFormatRequest.verticalResolution : Image vertical resolution.
# GetWorksheetWithFormatRequest.horizontalResolution : Image horizontal resolution.
# GetWorksheetWithFormatRequest.area : Represents the range to be printed.
# GetWorksheetWithFormatRequest.pageIndex : Represents the page to be printed
# GetWorksheetWithFormatRequest.onePagePerSheet : 
# GetWorksheetWithFormatRequest.printHeadings : 
# GetWorksheetWithFormatRequest.folder : The folder where the file is situated.
# GetWorksheetWithFormatRequest.storageName : The storage name where the file is situated.

{
    my $params = {
        'client' => {
            data_type => 'ApiClient',
            description => 'API Client.',
            required => '0',
        },
    };
    __PACKAGE__->method_documentation->{'get_worksheet_with_format'} = {
        summary => 'Retrieve the worksheet in a specified format from the workbook.',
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
        croak("Missing the required parameter 'name' when calling get_worksheet_with_format");
    }
    # verify the required parameter 'sheet_name' is set
    unless (defined $self->sheet_name) {
        croak("Missing the required parameter 'sheet_name' when calling get_worksheet_with_format");
    }

    # parse inputs
    my $_resource_path = 'v3.0/cells/{name}/worksheets/{sheetName}';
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
    if (defined $self->sheet_name) {
        my $_base_variable = "{" . "sheetName" . "}";
        my $_base_value = $client->to_path_value($self->sheet_name);
        $_resource_path =~ s/\Q$_base_variable\E/$_base_value/g;
    }

    if (defined $self->format) {
        $query_params->{'format'} = $client->to_query_value($self->format);
    }
    if (defined $self->vertical_resolution) {
        $query_params->{'verticalResolution'} = $client->to_query_value($self->vertical_resolution);
    }
    if (defined $self->horizontal_resolution) {
        $query_params->{'horizontalResolution'} = $client->to_query_value($self->horizontal_resolution);
    }
    if (defined $self->area) {
        $query_params->{'area'} = $client->to_query_value($self->area);
    }
    if (defined $self->page_index) {
        $query_params->{'pageIndex'} = $client->to_query_value($self->page_index);
    }
    if (defined $self->one_page_per_sheet) {
        $query_params->{'onePagePerSheet'} = $client->to_query_value($self->one_page_per_sheet);
    }
    if (defined $self->print_headings) {
        $query_params->{'printHeadings'} = $client->to_query_value($self->print_headings);
    }
    if (defined $self->folder) {
        $query_params->{'folder'} = $client->to_query_value($self->folder);
    }
    if (defined $self->storage_name) {
        $query_params->{'storageName'} = $client->to_query_value($self->storage_name);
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
    description => 'Retrieve the worksheet in a specified format from the workbook.',
    class => 'GetWorksheetWithFormatRequest',
    required => ['name', 'sheet_name'],
});

__PACKAGE__->method_documentation({
    'name' => {
        datatype => 'string',
        base_name => 'name',
        description => 'The file name.',
        format => '',
        read_only => '',
    },
    'sheet_name' => {
        datatype => 'string',
        base_name => 'sheetName',
        description => 'The worksheet name.',
        format => '',
        read_only => '',
    },
    'format' => {
        datatype => 'string',
        base_name => 'format',
        description => 'Export format(CSV/XLS/HTML/MHTML/ODS/PDF/XML/TXT/TIFF/XLSB/XLSM/XLSX/XLTM/XLTX/XPS/PNG/JPG/JPEG/GIF/EMF/BMP/MD[Markdown]/Numbers).',
        format => '',
        read_only => '',
    },
    'vertical_resolution' => {
        datatype => 'int',
        base_name => 'verticalResolution',
        description => 'Image vertical resolution.',
        format => '',
        read_only => '',
    },
    'horizontal_resolution' => {
        datatype => 'int',
        base_name => 'horizontalResolution',
        description => 'Image horizontal resolution.',
        format => '',
        read_only => '',
    },
    'area' => {
        datatype => 'string',
        base_name => 'area',
        description => 'Represents the range to be printed.',
        format => '',
        read_only => '',
    },
    'page_index' => {
        datatype => 'int',
        base_name => 'pageIndex',
        description => 'Represents the page to be printed',
        format => '',
        read_only => '',
    },
    'one_page_per_sheet' => {
        datatype => 'boolean',
        base_name => 'onePagePerSheet',
        description => '',
        format => '',
        read_only => '',
    },
    'print_headings' => {
        datatype => 'boolean',
        base_name => 'printHeadings',
        description => '',
        format => '',
        read_only => '',
    },
    'folder' => {
        datatype => 'string',
        base_name => 'folder',
        description => 'The folder where the file is situated.',
        format => '',
        read_only => '',
    },
    'storage_name' => {
        datatype => 'string',
        base_name => 'storageName',
        description => 'The storage name where the file is situated.',
        format => '',
        read_only => '',
    },
});

__PACKAGE__->attribute_map({
    'name' => 'name',
    'sheet_name' => 'sheetName',
    'format' => 'format',
    'vertical_resolution' => 'verticalResolution',
    'horizontal_resolution' => 'horizontalResolution',
    'area' => 'area',
    'page_index' => 'pageIndex',
    'one_page_per_sheet' => 'onePagePerSheet',
    'print_headings' => 'printHeadings',
    'folder' => 'folder',
    'storage_name' => 'storageName',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
