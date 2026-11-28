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

package AsposeCellsCloud::Request::GetWorksheetOleObjectRequest;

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
# GetWorksheetOleObjectRequest.name : The file name.
# GetWorksheetOleObjectRequest.sheetName : The worksheet name.
# GetWorksheetOleObjectRequest.objectNumber : The object number.
# GetWorksheetOleObjectRequest.format : Object conversion format(PNG/TIFF/JPEG/GIF/EMF/BMP).
# GetWorksheetOleObjectRequest.folder : The folder where the file is situated.
# GetWorksheetOleObjectRequest.storageName : The storage name where the file is situated.

{
    my $params = {
        'client' => {
            data_type => 'ApiClient',
            description => 'API Client.',
            required => '0',
        },
    };
    __PACKAGE__->method_documentation->{'get_worksheet_ole_object'} = {
        summary => 'Retrieve the OLE object in a specified format in the worksheet.',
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
        croak("Missing the required parameter 'name' when calling get_worksheet_ole_object");
    }
    # verify the required parameter 'sheet_name' is set
    unless (defined $self->sheet_name) {
        croak("Missing the required parameter 'sheet_name' when calling get_worksheet_ole_object");
    }
    # verify the required parameter 'object_number' is set
    unless (defined $self->object_number) {
        croak("Missing the required parameter 'object_number' when calling get_worksheet_ole_object");
    }

    # parse inputs
    my $_resource_path = 'v3.0/cells/{name}/worksheets/{sheetName}/oleobjects/{objectNumber}';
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
    if (defined $self->object_number) {
        my $_base_variable = "{" . "objectNumber" . "}";
        my $_base_value = $client->to_path_value($self->object_number);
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
    description => 'Retrieve the OLE object in a specified format in the worksheet.',
    class => 'GetWorksheetOleObjectRequest',
    required => ['name', 'sheet_name', 'object_number'],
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
    'object_number' => {
        datatype => 'int',
        base_name => 'objectNumber',
        description => 'The object number.',
        format => '',
        read_only => '',
    },
    'format' => {
        datatype => 'string',
        base_name => 'format',
        description => 'Object conversion format(PNG/TIFF/JPEG/GIF/EMF/BMP).',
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
    'object_number' => 'objectNumber',
    'format' => 'format',
    'folder' => 'folder',
    'storage_name' => 'storageName',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
