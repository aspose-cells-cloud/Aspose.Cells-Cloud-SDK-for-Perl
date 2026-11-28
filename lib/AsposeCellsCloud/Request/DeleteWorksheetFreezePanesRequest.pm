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

package AsposeCellsCloud::Request::DeleteWorksheetFreezePanesRequest;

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
# DeleteWorksheetFreezePanesRequest.name : The file name.
# DeleteWorksheetFreezePanesRequest.sheetName : The worksheet name.
# DeleteWorksheetFreezePanesRequest.row : Row index.
# DeleteWorksheetFreezePanesRequest.column : Column index.
# DeleteWorksheetFreezePanesRequest.freezedRows : Number of visible rows in top pane, no more than row index.
# DeleteWorksheetFreezePanesRequest.freezedColumns : Number of visible columns in left pane, no more than column index.
# DeleteWorksheetFreezePanesRequest.folder : The folder where the file is situated.
# DeleteWorksheetFreezePanesRequest.storageName : The storage name where the file is situated.

{
    my $params = {
        'client' => {
            data_type => 'ApiClient',
            description => 'API Client.',
            required => '0',
        },
    };
    __PACKAGE__->method_documentation->{'delete_worksheet_freeze_panes'} = {
        summary => 'Unfreeze panes in worksheet.',
        params => $params,
        returns => 'CellsCloudResponse',
    };
}

# Build the HTTP request description without performing any I/O.
# Returns { method, path, query_params, header_params, form_params, body }.
sub create_http_request {
    my ($self, %args) = @_;

    my $client = $args{'client'};

    # verify the required parameter 'name' is set
    unless (defined $self->name) {
        croak("Missing the required parameter 'name' when calling delete_worksheet_freeze_panes");
    }
    # verify the required parameter 'sheet_name' is set
    unless (defined $self->sheet_name) {
        croak("Missing the required parameter 'sheet_name' when calling delete_worksheet_freeze_panes");
    }
    # verify the required parameter 'row' is set
    unless (defined $self->row) {
        croak("Missing the required parameter 'row' when calling delete_worksheet_freeze_panes");
    }
    # verify the required parameter 'column' is set
    unless (defined $self->column) {
        croak("Missing the required parameter 'column' when calling delete_worksheet_freeze_panes");
    }
    # verify the required parameter 'freezed_rows' is set
    unless (defined $self->freezed_rows) {
        croak("Missing the required parameter 'freezed_rows' when calling delete_worksheet_freeze_panes");
    }
    # verify the required parameter 'freezed_columns' is set
    unless (defined $self->freezed_columns) {
        croak("Missing the required parameter 'freezed_columns' when calling delete_worksheet_freeze_panes");
    }

    # parse inputs
    my $_resource_path = 'v3.0/cells/{name}/worksheets/{sheetName}/freezepanes';
    my $_method = 'DELETE';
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

    if (defined $self->row) {
        $query_params->{'row'} = $client->to_query_value($self->row);
    }
    if (defined $self->column) {
        $query_params->{'column'} = $client->to_query_value($self->column);
    }
    if (defined $self->freezed_rows) {
        $query_params->{'freezedRows'} = $client->to_query_value($self->freezed_rows);
    }
    if (defined $self->freezed_columns) {
        $query_params->{'freezedColumns'} = $client->to_query_value($self->freezed_columns);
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
    description => 'Unfreeze panes in worksheet.',
    class => 'DeleteWorksheetFreezePanesRequest',
    required => ['name', 'sheet_name', 'row', 'column', 'freezed_rows', 'freezed_columns'],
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
    'row' => {
        datatype => 'int',
        base_name => 'row',
        description => 'Row index.',
        format => '',
        read_only => '',
    },
    'column' => {
        datatype => 'int',
        base_name => 'column',
        description => 'Column index.',
        format => '',
        read_only => '',
    },
    'freezed_rows' => {
        datatype => 'int',
        base_name => 'freezedRows',
        description => 'Number of visible rows in top pane, no more than row index.',
        format => '',
        read_only => '',
    },
    'freezed_columns' => {
        datatype => 'int',
        base_name => 'freezedColumns',
        description => 'Number of visible columns in left pane, no more than column index.',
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
    'row' => 'row',
    'column' => 'column',
    'freezed_rows' => 'freezedRows',
    'freezed_columns' => 'freezedColumns',
    'folder' => 'folder',
    'storage_name' => 'storageName',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
