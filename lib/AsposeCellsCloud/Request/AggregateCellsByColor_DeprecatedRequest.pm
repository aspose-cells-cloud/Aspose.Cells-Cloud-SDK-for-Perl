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

package AsposeCellsCloud::Request::AggregateCellsByColor_DeprecatedRequest;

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
# AggregateCellsByColor_DeprecatedRequest.Spreadsheet : Upload spreadsheet file.
# AggregateCellsByColor_DeprecatedRequest.worksheet : 
# AggregateCellsByColor_DeprecatedRequest.range : 
# AggregateCellsByColor_DeprecatedRequest.operation : 
# AggregateCellsByColor_DeprecatedRequest.colorPosition : 
# AggregateCellsByColor_DeprecatedRequest.region : Spreadsheet region/language setting (e.g., `en-US`, `fr-FR`). Influences number formatting, date parsing, and locale‑specific behavior.
# AggregateCellsByColor_DeprecatedRequest.password : The password for opening spreadsheet file.

{
    my $params = {
        'client' => {
            data_type => 'ApiClient',
            description => 'API Client.',
            required => '0',
        },
    };
    __PACKAGE__->method_documentation->{'aggregate_cells_by_color__deprecated'} = {
        summary => 'Deprecated: Use AggregateCellsByColor instead. This endpoint exists only for backward compatibility with clients that used the misspelled route calculate/aggergate/color. It will be removed in a future major version.',
        params => $params,
        returns => 'AggregateResultByColorResponse',
    };
}

# Build the HTTP request description without performing any I/O.
# Returns { method, path, query_params, header_params, form_params, body }.
sub create_http_request {
    my ($self, %args) = @_;

    my $client = $args{'client'};

    # verify the required parameter 'spreadsheet' is set
    unless (defined $self->spreadsheet) {
        croak("Missing the required parameter 'spreadsheet' when calling aggregate_cells_by_color__deprecated");
    }

    # parse inputs
    my $_resource_path = 'v4.0/cells/calculate/aggergate/color';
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

    if (defined $self->worksheet) {
        $query_params->{'worksheet'} = $client->to_query_value($self->worksheet);
    }
    if (defined $self->range) {
        $query_params->{'range'} = $client->to_query_value($self->range);
    }
    if (defined $self->operation) {
        $query_params->{'operation'} = $client->to_query_value($self->operation);
    }
    if (defined $self->color_position) {
        $query_params->{'colorPosition'} = $client->to_query_value($self->color_position);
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
    description => 'Deprecated: Use AggregateCellsByColor instead. This endpoint exists only for backward compatibility with clients that used the misspelled route calculate/aggergate/color. It will be removed in a future major version.',
    class => 'AggregateCellsByColor_DeprecatedRequest',
    required => ['spreadsheet'],
});

__PACKAGE__->method_documentation({
    'spreadsheet' => {
        datatype => 'File',
        base_name => 'Spreadsheet',
        description => 'Upload spreadsheet file.',
        format => '',
        read_only => '',
    },
    'worksheet' => {
        datatype => 'string',
        base_name => 'worksheet',
        description => '',
        format => '',
        read_only => '',
    },
    'range' => {
        datatype => 'string',
        base_name => 'range',
        description => '',
        format => '',
        read_only => '',
    },
    'operation' => {
        datatype => 'string',
        base_name => 'operation',
        description => '',
        format => '',
        read_only => '',
    },
    'color_position' => {
        datatype => 'string',
        base_name => 'colorPosition',
        description => '',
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
    'worksheet' => 'worksheet',
    'range' => 'range',
    'operation' => 'operation',
    'color_position' => 'colorPosition',
    'region' => 'region',
    'password' => 'password',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
