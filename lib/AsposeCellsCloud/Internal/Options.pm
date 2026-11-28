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

package AsposeCellsCloud::Internal::Options;

use strict;
use warnings;
use Carp qw(croak);
use Scalar::Util qw(blessed);
use JSON ();

use Exporter 'import';
our @EXPORT_OK = qw(
    common_parameter
    query_parameter
    query_parameters
    raw
    apply_options
    save_options
);

# Converts a wire name (PascalCase or camelCase) to the snake_case attribute
# name used by the generated requests.
sub _snake_case {
    my ($name) = @_;
    my $value = $name;
    $value =~ s/(.)([A-Z][a-z]+)/$1_$2/g;
    $value =~ s/([a-z0-9])([A-Z])/$1_$2/g;
    return lc $value;
}

# Resolves a wire name against a generated request's attribute_map
# (python_name => wire_name).  Matching ignores case so that the converter's
# historical "FontsLocation" spelling still finds the generated
# "fontsLocation" attribute.
sub _attribute_for {
    my ($request, $wire_name) = @_;
    return undef unless defined $request && defined $wire_name;

    my $map = eval { $request->attribute_map };
    $map = {} unless ref($map) eq 'HASH';

    for my $attribute (keys %$map) {
        return $attribute
            if lc($map->{$attribute}) eq lc($wire_name);
    }

    my $snake = _snake_case($wire_name);
    return $snake if exists $map->{$snake};

    for my $attribute (keys %$map) {
        return $attribute
            if lc($map->{$attribute}) eq lc($snake);
    }

    return undef;
}

# Sets a spec-defined optional parameter on a generated request.
sub common_parameter {
    my ($name, $value) = @_;

    return sub {
        my ($request) = @_;
        my $attribute = _attribute_for($request, $name);
        croak("unknown request parameter '$name' for " . (ref($request) || 'request'))
            unless defined $attribute;
        $request->$attribute($value);
        return;
    };
}

# Appends an implicit query parameter.  Generated Perl requests have no
# extra-query slot, so the value is stashed on the request and merged into the
# HTTP description by AsposeCellsCloud::Internal::SdkUtil::execute.
sub query_parameter {
    my ($name, $value) = @_;

    return sub {
        my ($request) = @_;
        croak("request is required") unless $request;
        $request->{__facade_query_params} ||= {};
        $request->{__facade_query_params}{$name} = $value;
        return;
    };
}

sub query_parameters {
    my ($params) = @_;
    croak("query parameters must be a hash reference")
        unless ref($params) eq 'HASH';

    my @options = map { query_parameter($_, $params->{$_}) } keys %$params;
    return raw(@options);
}

sub raw {
    my (@options) = @_;
    return sub {
        my ($request) = @_;
        for my $option (@options) {
            next unless defined $option;
            croak("option must be a code reference") unless ref($option) eq 'CODE';
            $option->($request);
        }
        return;
    };
}

sub apply_options {
    my ($request, $options) = @_;
    return unless defined $options;

    if (ref($options) eq 'CODE') {
        $options->($request);
        return;
    }
    if (ref($options) eq 'ARRAY') {
        for my $option (@$options) {
            next unless defined $option;
            croak("option must be a code reference") unless ref($option) eq 'CODE';
            $option->($request);
        }
        return;
    }
    croak("options must be a code reference or an array reference of code references");
}

# Serializes a SaveOptions model / hash into the "SaveOptions" query value.
sub save_options {
    my ($value) = @_;

    my $text;
    if (!ref($value)) {
        $text = $value;
    }
    else {
        my $data = $value;
        if (blessed($value) && $value->can('to_hash')) {
            $data = $value->to_hash;
        }
        $text = JSON::to_json($data);
    }
    return query_parameter('SaveOptions', $text);
}

1;
