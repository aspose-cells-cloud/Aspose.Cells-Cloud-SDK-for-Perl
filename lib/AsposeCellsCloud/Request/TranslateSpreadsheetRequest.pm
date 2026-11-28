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

package AsposeCellsCloud::Request::TranslateSpreadsheetRequest;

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
# TranslateSpreadsheetRequest.Spreadsheet : Upload spreadsheet file.
# TranslateSpreadsheetRequest.targetLanguage : The target language code for translation (e.g., "es", "fr", "de").
# TranslateSpreadsheetRequest.customEndpoint : Optional. Full Chat Completions endpoint URL.
# TranslateSpreadsheetRequest.customApiKey : Optional. API key for the custom AI service.
# TranslateSpreadsheetRequest.customModel : Optional. Model name to use.
# TranslateSpreadsheetRequest.region : Spreadsheet region/language setting (e.g., `en-US`, `fr-FR`). Influences number formatting, date parsing, and locale‑specific behavior.
# TranslateSpreadsheetRequest.password : The password for opening spreadsheet file.

{
    my $params = {
        'client' => {
            data_type => 'ApiClient',
            description => 'API Client.',
            required => '0',
        },
    };
    __PACKAGE__->method_documentation->{'translate_spreadsheet'} = {
        summary => 'Translates the entire spreadsheet to the specified target language.',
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
        croak("Missing the required parameter 'spreadsheet' when calling translate_spreadsheet");
    }
    # verify the required parameter 'target_language' is set
    unless (defined $self->target_language) {
        croak("Missing the required parameter 'target_language' when calling translate_spreadsheet");
    }

    # parse inputs
    my $_resource_path = 'v4.0/cells/ai/translate/spreadsheet';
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

    if (defined $self->target_language) {
        $query_params->{'targetLanguage'} = $client->to_query_value($self->target_language);
    }
    if (defined $self->custom_endpoint) {
        $query_params->{'customEndpoint'} = $client->to_query_value($self->custom_endpoint);
    }
    if (defined $self->custom_api_key) {
        $query_params->{'customApiKey'} = $client->to_query_value($self->custom_api_key);
    }
    if (defined $self->custom_model) {
        $query_params->{'customModel'} = $client->to_query_value($self->custom_model);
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
    description => 'Translates the entire spreadsheet to the specified target language.',
    class => 'TranslateSpreadsheetRequest',
    required => ['spreadsheet', 'target_language'],
});

__PACKAGE__->method_documentation({
    'spreadsheet' => {
        datatype => 'File',
        base_name => 'Spreadsheet',
        description => 'Upload spreadsheet file.',
        format => '',
        read_only => '',
    },
    'target_language' => {
        datatype => 'string',
        base_name => 'targetLanguage',
        description => 'The target language code for translation (e.g., "es", "fr", "de").',
        format => '',
        read_only => '',
    },
    'custom_endpoint' => {
        datatype => 'string',
        base_name => 'customEndpoint',
        description => 'Optional. Full Chat Completions endpoint URL.',
        format => '',
        read_only => '',
    },
    'custom_api_key' => {
        datatype => 'string',
        base_name => 'customApiKey',
        description => 'Optional. API key for the custom AI service.',
        format => '',
        read_only => '',
    },
    'custom_model' => {
        datatype => 'string',
        base_name => 'customModel',
        description => 'Optional. Model name to use.',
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
    'target_language' => 'targetLanguage',
    'custom_endpoint' => 'customEndpoint',
    'custom_api_key' => 'customApiKey',
    'custom_model' => 'customModel',
    'region' => 'region',
    'password' => 'password',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
