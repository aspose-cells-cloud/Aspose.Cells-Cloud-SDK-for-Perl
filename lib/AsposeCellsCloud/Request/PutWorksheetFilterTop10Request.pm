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

package AsposeCellsCloud::Request::PutWorksheetFilterTop10Request;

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
# PutWorksheetFilterTop10Request.name : The workbook name.
# PutWorksheetFilterTop10Request.sheetName : The worksheet name.
# PutWorksheetFilterTop10Request.range : Represents the range to which the specified AutoFilter applies.
# PutWorksheetFilterTop10Request.fieldIndex : The integer offset of the field on which you want to base the filter (from the left of the list; the leftmost field is field 0).
# PutWorksheetFilterTop10Request.isTop : Indicates whether filter from top or bottom
# PutWorksheetFilterTop10Request.isPercent : Indicates whether the items is percent or count
# PutWorksheetFilterTop10Request.itemCount : The item count
# PutWorksheetFilterTop10Request.matchBlanks : Match all blank cell in the list.
# PutWorksheetFilterTop10Request.refresh : Refresh auto filters to hide or unhide the rows.
# PutWorksheetFilterTop10Request.folder : The folder where the file is situated.
# PutWorksheetFilterTop10Request.storageName : The storage name where the file is situated.

{
    my $params = {
        'client' => {
            data_type => 'ApiClient',
            description => 'API Client.',
            required => '0',
        },
    };
    __PACKAGE__->method_documentation->{'put_worksheet_filter_top10'} = {
        summary => 'Filter the top 10 items in the list in the worksheet.',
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
        croak("Missing the required parameter 'name' when calling put_worksheet_filter_top10");
    }
    # verify the required parameter 'sheet_name' is set
    unless (defined $self->sheet_name) {
        croak("Missing the required parameter 'sheet_name' when calling put_worksheet_filter_top10");
    }
    # verify the required parameter 'range' is set
    unless (defined $self->range) {
        croak("Missing the required parameter 'range' when calling put_worksheet_filter_top10");
    }
    # verify the required parameter 'field_index' is set
    unless (defined $self->field_index) {
        croak("Missing the required parameter 'field_index' when calling put_worksheet_filter_top10");
    }
    # verify the required parameter 'is_top' is set
    unless (defined $self->is_top) {
        croak("Missing the required parameter 'is_top' when calling put_worksheet_filter_top10");
    }
    # verify the required parameter 'is_percent' is set
    unless (defined $self->is_percent) {
        croak("Missing the required parameter 'is_percent' when calling put_worksheet_filter_top10");
    }
    # verify the required parameter 'item_count' is set
    unless (defined $self->item_count) {
        croak("Missing the required parameter 'item_count' when calling put_worksheet_filter_top10");
    }

    # parse inputs
    my $_resource_path = 'v3.0/cells/{name}/worksheets/{sheetName}/autoFilter/filterTop10';
    my $_method = 'PUT';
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

    if (defined $self->range) {
        $query_params->{'range'} = $client->to_query_value($self->range);
    }
    if (defined $self->field_index) {
        $query_params->{'fieldIndex'} = $client->to_query_value($self->field_index);
    }
    if (defined $self->is_top) {
        $query_params->{'isTop'} = $client->to_query_value($self->is_top);
    }
    if (defined $self->is_percent) {
        $query_params->{'isPercent'} = $client->to_query_value($self->is_percent);
    }
    if (defined $self->item_count) {
        $query_params->{'itemCount'} = $client->to_query_value($self->item_count);
    }
    if (defined $self->match_blanks) {
        $query_params->{'matchBlanks'} = $client->to_query_value($self->match_blanks);
    }
    if (defined $self->refresh) {
        $query_params->{'refresh'} = $client->to_query_value($self->refresh);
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
    description => 'Filter the top 10 items in the list in the worksheet.',
    class => 'PutWorksheetFilterTop10Request',
    required => ['name', 'sheet_name', 'range', 'field_index', 'is_top', 'is_percent', 'item_count'],
});

__PACKAGE__->method_documentation({
    'name' => {
        datatype => 'string',
        base_name => 'name',
        description => 'The workbook name.',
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
    'range' => {
        datatype => 'string',
        base_name => 'range',
        description => 'Represents the range to which the specified AutoFilter applies.',
        format => '',
        read_only => '',
    },
    'field_index' => {
        datatype => 'int',
        base_name => 'fieldIndex',
        description => 'The integer offset of the field on which you want to base the filter (from the left of the list; the leftmost field is field 0).',
        format => '',
        read_only => '',
    },
    'is_top' => {
        datatype => 'boolean',
        base_name => 'isTop',
        description => 'Indicates whether filter from top or bottom',
        format => '',
        read_only => '',
    },
    'is_percent' => {
        datatype => 'boolean',
        base_name => 'isPercent',
        description => 'Indicates whether the items is percent or count',
        format => '',
        read_only => '',
    },
    'item_count' => {
        datatype => 'int',
        base_name => 'itemCount',
        description => 'The item count',
        format => '',
        read_only => '',
    },
    'match_blanks' => {
        datatype => 'boolean',
        base_name => 'matchBlanks',
        description => 'Match all blank cell in the list.',
        format => '',
        read_only => '',
    },
    'refresh' => {
        datatype => 'boolean',
        base_name => 'refresh',
        description => 'Refresh auto filters to hide or unhide the rows.',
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
    'range' => 'range',
    'field_index' => 'fieldIndex',
    'is_top' => 'isTop',
    'is_percent' => 'isPercent',
    'item_count' => 'itemCount',
    'match_blanks' => 'matchBlanks',
    'refresh' => 'refresh',
    'folder' => 'folder',
    'storage_name' => 'storageName',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
