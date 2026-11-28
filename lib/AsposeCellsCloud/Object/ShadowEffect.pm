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

package AsposeCellsCloud::Object::ShadowEffect;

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

__PACKAGE__->class_documentation({description => 'This class specifies the shadow effect of the chart element or shape.',
                                  class => 'ShadowEffect',
                                  required => [],
}                                 );

__PACKAGE__->method_documentation({
    'angle' => {
        datatype => 'number',
        base_name => 'Angle',
        description => 'Gets and sets the lighting angle. Range from 0 to 359.9 degrees.',
        format => '',
        read_only => '',
    },
    'blur' => {
        datatype => 'number',
        base_name => 'Blur',
        description => 'Gets and sets the blur of the shadow. Range from 0 to 100 points.',
        format => '',
        read_only => '',
    },
    'color' => {
        datatype => 'CellsColor',
        base_name => 'Color',
        description => 'Gets and sets the color of the shadow.',
        format => '',
        read_only => '',
    },
    'distance' => {
        datatype => 'number',
        base_name => 'Distance',
        description => 'Gets and sets the distance of the shadow. Range from 0 to 200 points.',
        format => '',
        read_only => '',
    },
    'preset_type' => {
        datatype => 'string',
        base_name => 'PresetType',
        description => 'Gets and sets the preset shadow type of the shadow.',
        format => '',
        read_only => '',
    },
    'size' => {
        datatype => 'number',
        base_name => 'Size',
        description => 'Gets and sets the size of the shadow. Range from 0 to 2.0. Meaningless in inner shadow.',
        format => '',
        read_only => '',
    },
    'transparency' => {
        datatype => 'number',
        base_name => 'Transparency',
        description => 'Gets and sets the degree of transparency of the shadow. Range from 0.0 (opaque) to 1.0 (clear).',
        format => '',
        read_only => '',
    },
});

__PACKAGE__->swagger_types({
    'angle' => 'number',
    'blur' => 'number',
    'color' => 'CellsColor',
    'distance' => 'number',
    'preset_type' => 'string',
    'size' => 'number',
    'transparency' => 'number',
});

__PACKAGE__->attribute_map({
    'angle' => 'Angle',
    'blur' => 'Blur',
    'color' => 'Color',
    'distance' => 'Distance',
    'preset_type' => 'PresetType',
    'size' => 'Size',
    'transparency' => 'Transparency',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
