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

package AsposeCellsCloud::Object::Workbook;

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

__PACKAGE__->class_documentation({description => 'Represents a root object to create an Excel spreadsheet.',
                                  class => 'Workbook',
                                  required => [],
}                                 );

__PACKAGE__->method_documentation({
    'file_name' => {
        datatype => 'string',
        base_name => 'FileName',
        description => 'Gets and sets the current file name.',
        format => '',
        read_only => '',
    },
    'links' => {
        datatype => 'ARRAY[Link]',
        base_name => 'Links',
        description => 'A property of type List Link named Links is specified to be serialized as an XmlElement with the tag "link".',
        format => '',
        read_only => '',
    },
    'worksheets' => {
        datatype => 'LinkElement',
        base_name => 'Worksheets',
        description => 'Gets the collection in the spreadsheet.',
        format => '',
        read_only => '',
    },
    'default_style' => {
        datatype => 'LinkElement',
        base_name => 'DefaultStyle',
        description => 'Gets or sets the default object of the workbook.',
        format => '',
        read_only => '',
    },
    'document_properties' => {
        datatype => 'LinkElement',
        base_name => 'DocumentProperties',
        description => '',
        format => '',
        read_only => '',
    },
    'names' => {
        datatype => 'LinkElement',
        base_name => 'Names',
        description => '',
        format => '',
        read_only => '',
    },
    'settings' => {
        datatype => 'LinkElement',
        base_name => 'Settings',
        description => 'Represents the workbook settings.',
        format => '',
        read_only => '',
    },
    'is_write_protected' => {
        datatype => 'string',
        base_name => 'IsWriteProtected',
        description => '',
        format => '',
        read_only => '',
    },
    'is_protected' => {
        datatype => 'string',
        base_name => 'IsProtected',
        description => '',
        format => '',
        read_only => '',
    },
    'is_encryption' => {
        datatype => 'string',
        base_name => 'IsEncryption',
        description => '',
        format => '',
        read_only => '',
    },
    'password' => {
        datatype => 'string',
        base_name => 'Password',
        description => '',
        format => '',
        read_only => '',
    },
});

__PACKAGE__->swagger_types({
    'file_name' => 'string',
    'links' => 'ARRAY[Link]',
    'worksheets' => 'LinkElement',
    'default_style' => 'LinkElement',
    'document_properties' => 'LinkElement',
    'names' => 'LinkElement',
    'settings' => 'LinkElement',
    'is_write_protected' => 'string',
    'is_protected' => 'string',
    'is_encryption' => 'string',
    'password' => 'string',
});

__PACKAGE__->attribute_map({
    'file_name' => 'FileName',
    'links' => 'Links',
    'worksheets' => 'Worksheets',
    'default_style' => 'DefaultStyle',
    'document_properties' => 'DocumentProperties',
    'names' => 'Names',
    'settings' => 'Settings',
    'is_write_protected' => 'IsWriteProtected',
    'is_protected' => 'IsProtected',
    'is_encryption' => 'IsEncryption',
    'password' => 'Password',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
