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

package AsposeCellsCloud::Object::ChartDataTable;

require 5.6.0;
use strict;
use warnings;
use utf8;
use JSON qw(decode_json);
use Data::Dumper;
use Module::Runtime qw(use_module);
use Log::Any qw($log);
use Date::Parse;
use DateTime;

use base ("Class::Accessor", "Class::Data::Inheritable");

__PACKAGE__->mk_classdata('attribute_map' => {});
__PACKAGE__->mk_classdata('swagger_types' => {});
__PACKAGE__->mk_classdata('method_documentation' => {});
__PACKAGE__->mk_classdata('class_documentation' => {});

# primitive swagger types are passed through as-is
my %PRIMITIVE_TYPES = map { $_ => 1 } (
    'int', 'double', 'float', 'number', 'string', 'boolean', 'bool',
    'object', 'File', 'map[string,object]',
);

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

# return perl hash
sub to_hash {
    return decode_json(JSON->new->convert_blessed->encode(shift));
}

# used by JSON for serialization
sub TO_JSON {
    my $self = shift;
    my $_data = {};
    foreach my $_key (keys %{$self->attribute_map}) {
        if (defined $self->{$_key}) {
            $_data->{$self->attribute_map->{$_key}} = $self->{$_key};
        }
    }
    return $_data;
}

# from Perl hashref
sub from_hash {
    my ($self, $hash) = @_;

    return $self unless defined $hash && ref $hash eq 'HASH';

    # loop through attributes and use swagger_types to deserialize the data
    while (my ($_key, $_type) = each %{$self->swagger_types}) {
        my $_json_attribute = $self->attribute_map->{$_key};
        if (exists $hash->{$_json_attribute}) {
            $self->{$_key} = $self->_deserialize($_type, $hash->{$_json_attribute});
        } else {
            $log->debugf("Warning: %s (%s) does not exist in input hash\n", $_key, $_json_attribute);
        }
    }

    return $self;
}

# deserialize data by swagger type (arrays recurse into their element type)
sub _deserialize {
    my ($self, $type, $data) = @_;
    $log->debugf("deserializing %s with %s", $type, Dumper($data));

    return $data unless defined $data;

    if ($type =~ /^ARRAY\[(.+)\]$/i) { # array
        my $_subclass = $1;
        return $data unless ref $data eq 'ARRAY';
        my @_array = ();
        foreach my $_element (@$data) {
            push @_array, $self->_deserialize($_subclass, $_element);
        }
        return \@_array;
    } elsif ($type eq 'DateTime') {
        return DateTime->from_epoch(epoch => str2time($data));
    } elsif ($PRIMITIVE_TYPES{$type}) {
        return $data;
    } else { # model
        return $data unless ref $data eq 'HASH';
        my $_instance = use_module("AsposeCellsCloud::Object::$type")->new();
        return $_instance->from_hash($data);
    }
}

__PACKAGE__->class_documentation({description => 'Represents a chart data table.',
                                  class => 'ChartDataTable',
                                  required => [],
}                                 );

__PACKAGE__->method_documentation({
    'auto_scale_font' => {
        datatype => 'boolean',
        base_name => 'AutoScaleFont',
        description => 'True if the text in the object changes font size when the object size changes. The default value is True.',
        format => '',
        read_only => '',
    },
    'background_mode' => {
        datatype => 'string',
        base_name => 'BackgroundMode',
        description => 'Gets and sets the display mode of the background',
        format => '',
        read_only => '',
    },
    'border' => {
        datatype => 'Line',
        base_name => 'Border',
        description => 'Returns a Border object that represents the border of the object',
        format => '',
        read_only => '',
    },
    'font' => {
        datatype => 'Font',
        base_name => 'Font',
        description => 'Gets a object which represents the font setting of the specified chart data table.',
        format => '',
        read_only => '',
    },
    'has_border_horizontal' => {
        datatype => 'boolean',
        base_name => 'HasBorderHorizontal',
        description => 'True if the chart data table has horizontal cell borders',
        format => '',
        read_only => '',
    },
    'has_border_outline' => {
        datatype => 'boolean',
        base_name => 'HasBorderOutline',
        description => 'True if the chart data table has outline borders',
        format => '',
        read_only => '',
    },
    'has_border_vertical' => {
        datatype => 'boolean',
        base_name => 'HasBorderVertical',
        description => 'True if the chart data table has vertical cell borders',
        format => '',
        read_only => '',
    },
    'show_legend_key' => {
        datatype => 'boolean',
        base_name => 'ShowLegendKey',
        description => 'True if the data label legend key is visible.',
        format => '',
        read_only => '',
    },
    'link' => {
        datatype => 'Link',
        base_name => 'link',
        description => '',
        format => '',
        read_only => '',
    },
});

__PACKAGE__->swagger_types({
    'auto_scale_font' => 'boolean',
    'background_mode' => 'string',
    'border' => 'Line',
    'font' => 'Font',
    'has_border_horizontal' => 'boolean',
    'has_border_outline' => 'boolean',
    'has_border_vertical' => 'boolean',
    'show_legend_key' => 'boolean',
    'link' => 'Link',
});

__PACKAGE__->attribute_map({
    'auto_scale_font' => 'AutoScaleFont',
    'background_mode' => 'BackgroundMode',
    'border' => 'Border',
    'font' => 'Font',
    'has_border_horizontal' => 'HasBorderHorizontal',
    'has_border_outline' => 'HasBorderOutline',
    'has_border_vertical' => 'HasBorderVertical',
    'show_legend_key' => 'ShowLegendKey',
    'link' => 'link',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
