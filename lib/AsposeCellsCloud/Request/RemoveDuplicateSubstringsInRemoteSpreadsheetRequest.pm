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

package AsposeCellsCloud::Request::RemoveDuplicateSubstringsInRemoteSpreadsheetRequest;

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
# RemoveDuplicateSubstringsInRemoteSpreadsheetRequest.name : (Required) The name of the workbook file to be retrieved.
# RemoveDuplicateSubstringsInRemoteSpreadsheetRequest.worksheet : Specify the worksheet of spreadsheet.
# RemoveDuplicateSubstringsInRemoteSpreadsheetRequest.range : Specify the worksheet range of spreadsheet.
# RemoveDuplicateSubstringsInRemoteSpreadsheetRequest.delimiters : comma, semicolon, space, tab, line-break
# RemoveDuplicateSubstringsInRemoteSpreadsheetRequest.treatConsecutiveDelimitersAsOne : collapse adjacent delimiters into a single separator.
# RemoveDuplicateSubstringsInRemoteSpreadsheetRequest.caseSensitive : 
# RemoveDuplicateSubstringsInRemoteSpreadsheetRequest.folder : (Optional) The folder path where the workbook is stored. The default is null.
# RemoveDuplicateSubstringsInRemoteSpreadsheetRequest.storageName : (Optional) The name of the storage if using custom cloud storage. Use default storage if omitted.
# RemoveDuplicateSubstringsInRemoteSpreadsheetRequest.region : Spreadsheet region/language setting (e.g., `en-US`, `fr-FR`). Influences number formatting, date parsing, and locale‑specific behavior.
# RemoveDuplicateSubstringsInRemoteSpreadsheetRequest.password : The password for opening spreadsheet file.

{
    my $params = {
        'client' => {
            data_type => 'ApiClient',
            description => 'API Client.',
            required => '0',
        },
    };
    __PACKAGE__->method_documentation->{'remove_duplicate_substrings_in_remote_spreadsheet'} = {
        summary => 'Finds and removes repeated substrings inside every cell of the chosen range, using user-defined or preset delimiters, while preserving formulas, formatting and data-validation.',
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
        croak("Missing the required parameter 'name' when calling remove_duplicate_substrings_in_remote_spreadsheet");
    }
    # verify the required parameter 'worksheet' is set
    unless (defined $self->worksheet) {
        croak("Missing the required parameter 'worksheet' when calling remove_duplicate_substrings_in_remote_spreadsheet");
    }
    # verify the required parameter 'range' is set
    unless (defined $self->range) {
        croak("Missing the required parameter 'range' when calling remove_duplicate_substrings_in_remote_spreadsheet");
    }
    # verify the required parameter 'delimiters' is set
    unless (defined $self->delimiters) {
        croak("Missing the required parameter 'delimiters' when calling remove_duplicate_substrings_in_remote_spreadsheet");
    }

    # parse inputs
    my $_resource_path = 'v4.0/cells/{name}/worksheets/{worksheet}/range/{range}/content/remove/duplicate-substrings';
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
    if (defined $self->worksheet) {
        my $_base_variable = "{" . "worksheet" . "}";
        my $_base_value = $client->to_path_value($self->worksheet);
        $_resource_path =~ s/\Q$_base_variable\E/$_base_value/g;
    }
    if (defined $self->range) {
        my $_base_variable = "{" . "range" . "}";
        my $_base_value = $client->to_path_value($self->range);
        $_resource_path =~ s/\Q$_base_variable\E/$_base_value/g;
    }

    if (defined $self->delimiters) {
        $query_params->{'delimiters'} = $client->to_query_value($self->delimiters);
    }
    if (defined $self->treat_consecutive_delimiters_as_one) {
        $query_params->{'treatConsecutiveDelimitersAsOne'} = $client->to_query_value($self->treat_consecutive_delimiters_as_one);
    }
    if (defined $self->case_sensitive) {
        $query_params->{'caseSensitive'} = $client->to_query_value($self->case_sensitive);
    }
    if (defined $self->folder) {
        $query_params->{'folder'} = $client->to_query_value($self->folder);
    }
    if (defined $self->storage_name) {
        $query_params->{'storageName'} = $client->to_query_value($self->storage_name);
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
    description => 'Finds and removes repeated substrings inside every cell of the chosen range, using user-defined or preset delimiters, while preserving formulas, formatting and data-validation.',
    class => 'RemoveDuplicateSubstringsInRemoteSpreadsheetRequest',
    required => ['name', 'worksheet', 'range', 'delimiters'],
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
        description => 'Specify the worksheet of spreadsheet.',
        format => '',
        read_only => '',
    },
    'range' => {
        datatype => 'string',
        base_name => 'range',
        description => 'Specify the worksheet range of spreadsheet.',
        format => '',
        read_only => '',
    },
    'delimiters' => {
        datatype => 'string',
        base_name => 'delimiters',
        description => 'comma, semicolon, space, tab, line-break',
        format => '',
        read_only => '',
    },
    'treat_consecutive_delimiters_as_one' => {
        datatype => 'boolean',
        base_name => 'treatConsecutiveDelimitersAsOne',
        description => 'collapse adjacent delimiters into a single separator.',
        format => '',
        read_only => '',
    },
    'case_sensitive' => {
        datatype => 'boolean',
        base_name => 'caseSensitive',
        description => '',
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
    'range' => 'range',
    'delimiters' => 'delimiters',
    'treat_consecutive_delimiters_as_one' => 'treatConsecutiveDelimitersAsOne',
    'case_sensitive' => 'caseSensitive',
    'folder' => 'folder',
    'storage_name' => 'storageName',
    'region' => 'region',
    'password' => 'password',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
