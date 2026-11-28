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

package AsposeCellsCloud::Request::ReplaceSpreadsheetContentRequest;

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
# ReplaceSpreadsheetContentRequest.Spreadsheet : Upload spreadsheet file.
# ReplaceSpreadsheetContentRequest.searchText : Specify the search content.
# ReplaceSpreadsheetContentRequest.replaceText : Specify the replace content.
# ReplaceSpreadsheetContentRequest.worksheet : Specify the worksheet for the replace.
# ReplaceSpreadsheetContentRequest.cellArea : Specify the cell area for the replace.
# ReplaceSpreadsheetContentRequest.region : Spreadsheet region/language setting (e.g., `en-US`, `fr-FR`). Influences number formatting, date parsing, and locale‑specific behavior.
# ReplaceSpreadsheetContentRequest.password : The password for opening spreadsheet file.

{
    my $params = {
        'client' => {
            data_type => 'ApiClient',
            description => 'API Client.',
            required => '0',
        },
    };
    __PACKAGE__->method_documentation->{'replace_spreadsheet_content'} = {
        summary => 'Replace text in the local spreadsheet.',
        params => $params,
        returns => 'File',
    };
}

# Build the HTTP request description without performing any I/O.
# Returns { method, path, query_params, header_params, form_params, body }.
sub create_http_request {
    my ($self, %args) = @_;

    my $client = $args{'client'};

    # verify the required parameter 'spreadsheet' is set
    unless (defined $self->spreadsheet) {
        croak("Missing the required parameter 'spreadsheet' when calling replace_spreadsheet_content");
    }
    # verify the required parameter 'search_text' is set
    unless (defined $self->search_text) {
        croak("Missing the required parameter 'search_text' when calling replace_spreadsheet_content");
    }
    # verify the required parameter 'replace_text' is set
    unless (defined $self->replace_text) {
        croak("Missing the required parameter 'replace_text' when calling replace_spreadsheet_content");
    }

    # parse inputs
    my $_resource_path = 'v4.0/cells/replace/content';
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

    if (defined $self->search_text) {
        $query_params->{'searchText'} = $client->to_query_value($self->search_text);
    }
    if (defined $self->replace_text) {
        $query_params->{'replaceText'} = $client->to_query_value($self->replace_text);
    }
    if (defined $self->worksheet) {
        $query_params->{'worksheet'} = $client->to_query_value($self->worksheet);
    }
    if (defined $self->cell_area) {
        $query_params->{'cellArea'} = $client->to_query_value($self->cell_area);
    }
    if (defined $self->region) {
        $query_params->{'region'} = $client->to_query_value($self->region);
    }
    if (defined $self->password) {
        $query_params->{'password'} = $client->to_query_value($self->password);
    }

    if (defined $self->spreadsheet) {
        $form_params->{basename($self->spreadsheet)} = [$self->spreadsheet, basename($self->spreadsheet), 'application/octet-stream'];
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
    description => 'Replace text in the local spreadsheet.',
    class => 'ReplaceSpreadsheetContentRequest',
    required => ['spreadsheet', 'search_text', 'replace_text'],
});

__PACKAGE__->method_documentation({
    'spreadsheet' => {
        datatype => 'File',
        base_name => 'Spreadsheet',
        description => 'Upload spreadsheet file.',
        format => '',
        read_only => '',
    },
    'search_text' => {
        datatype => 'string',
        base_name => 'searchText',
        description => 'Specify the search content.',
        format => '',
        read_only => '',
    },
    'replace_text' => {
        datatype => 'string',
        base_name => 'replaceText',
        description => 'Specify the replace content.',
        format => '',
        read_only => '',
    },
    'worksheet' => {
        datatype => 'string',
        base_name => 'worksheet',
        description => 'Specify the worksheet for the replace.',
        format => '',
        read_only => '',
    },
    'cell_area' => {
        datatype => 'string',
        base_name => 'cellArea',
        description => 'Specify the cell area for the replace.',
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
    'spreadsheet' => 'Spreadsheet',
    'search_text' => 'searchText',
    'replace_text' => 'replaceText',
    'worksheet' => 'worksheet',
    'cell_area' => 'cellArea',
    'region' => 'region',
    'password' => 'password',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
