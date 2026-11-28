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

package AsposeCellsCloud::Request::PostPivotTableCellStyleRequest;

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
# PostPivotTableCellStyleRequest.name : The file name.
# PostPivotTableCellStyleRequest.sheetName : The worksheet name.
# PostPivotTableCellStyleRequest.pivotTableIndex : The PivotTable index.
# PostPivotTableCellStyleRequest.column : The column index of the cell.
# PostPivotTableCellStyleRequest.row : The row index of the cell.
# PostPivotTableCellStyleRequest.style : Style Style description in request body.
# PostPivotTableCellStyleRequest.needReCalculate : Whether the specific PivotTable calculate(true/false).
# PostPivotTableCellStyleRequest.folder : The folder where the file is situated.
# PostPivotTableCellStyleRequest.storageName : The storage name where the file is situated.

{
    my $params = {
        'client' => {
            data_type => 'ApiClient',
            description => 'API Client.',
            required => '0',
        },
    };
    __PACKAGE__->method_documentation->{'post_pivot_table_cell_style'} = {
        summary => 'Update cell style in the PivotTable.',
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
        croak("Missing the required parameter 'name' when calling post_pivot_table_cell_style");
    }
    # verify the required parameter 'sheet_name' is set
    unless (defined $self->sheet_name) {
        croak("Missing the required parameter 'sheet_name' when calling post_pivot_table_cell_style");
    }
    # verify the required parameter 'pivot_table_index' is set
    unless (defined $self->pivot_table_index) {
        croak("Missing the required parameter 'pivot_table_index' when calling post_pivot_table_cell_style");
    }
    # verify the required parameter 'column' is set
    unless (defined $self->column) {
        croak("Missing the required parameter 'column' when calling post_pivot_table_cell_style");
    }
    # verify the required parameter 'row' is set
    unless (defined $self->row) {
        croak("Missing the required parameter 'row' when calling post_pivot_table_cell_style");
    }
    # verify the required parameter 'style' is set
    unless (defined $self->style) {
        croak("Missing the required parameter 'style' when calling post_pivot_table_cell_style");
    }

    # parse inputs
    my $_resource_path = 'v3.0/cells/{name}/worksheets/{sheetName}/pivottables/{pivotTableIndex}/Format';
    my $_method = 'POST';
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
    if (defined $self->pivot_table_index) {
        my $_base_variable = "{" . "pivotTableIndex" . "}";
        my $_base_value = $client->to_path_value($self->pivot_table_index);
        $_resource_path =~ s/\Q$_base_variable\E/$_base_value/g;
    }

    if (defined $self->column) {
        $query_params->{'column'} = $client->to_query_value($self->column);
    }
    if (defined $self->row) {
        $query_params->{'row'} = $client->to_query_value($self->row);
    }
    if (defined $self->need_re_calculate) {
        $query_params->{'needReCalculate'} = $client->to_query_value($self->need_re_calculate);
    }
    if (defined $self->folder) {
        $query_params->{'folder'} = $client->to_query_value($self->folder);
    }
    if (defined $self->storage_name) {
        $query_params->{'storageName'} = $client->to_query_value($self->storage_name);
    }

    # body params
    if (defined $self->style) {
        $_body_data = JSON->new->convert_blessed->encode($self->style);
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
    description => 'Update cell style in the PivotTable.',
    class => 'PostPivotTableCellStyleRequest',
    required => ['name', 'sheet_name', 'pivot_table_index', 'column', 'row', 'style'],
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
    'pivot_table_index' => {
        datatype => 'int',
        base_name => 'pivotTableIndex',
        description => 'The PivotTable index.',
        format => '',
        read_only => '',
    },
    'column' => {
        datatype => 'int',
        base_name => 'column',
        description => 'The column index of the cell.',
        format => '',
        read_only => '',
    },
    'row' => {
        datatype => 'int',
        base_name => 'row',
        description => 'The row index of the cell.',
        format => '',
        read_only => '',
    },
    'style' => {
        datatype => 'Style',
        base_name => 'style',
        description => 'Style Style description in request body.',
        format => '',
        read_only => '',
    },
    'need_re_calculate' => {
        datatype => 'boolean',
        base_name => 'needReCalculate',
        description => 'Whether the specific PivotTable calculate(true/false).',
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
    'pivot_table_index' => 'pivotTableIndex',
    'column' => 'column',
    'row' => 'row',
    'style' => 'style',
    'need_re_calculate' => 'needReCalculate',
    'folder' => 'folder',
    'storage_name' => 'storageName',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
