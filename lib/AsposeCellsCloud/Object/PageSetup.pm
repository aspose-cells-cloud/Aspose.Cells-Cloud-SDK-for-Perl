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

package AsposeCellsCloud::Object::PageSetup;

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

__PACKAGE__->class_documentation({description => 'excel print page setting',
                                  class => 'PageSetup',
                                  required => [],
}                                 );

__PACKAGE__->method_documentation({
    'black_and_white' => {
        datatype => 'boolean',
        base_name => 'BlackAndWhite',
        description => 'Represents if elements of the document will be printed in black and white.',
        format => '',
        read_only => '',
    },
    'bottom_margin' => {
        datatype => 'number',
        base_name => 'BottomMargin',
        description => 'Represents the size of the bottom margin, in unit of centimeters.',
        format => '',
        read_only => '',
    },
    'center_horizontally' => {
        datatype => 'boolean',
        base_name => 'CenterHorizontally',
        description => 'Represent if the sheet is printed centered horizontally.',
        format => '',
        read_only => '',
    },
    'center_vertically' => {
        datatype => 'boolean',
        base_name => 'CenterVertically',
        description => 'Represent if the sheet is printed centered vertically.',
        format => '',
        read_only => '',
    },
    'first_page_number' => {
        datatype => 'int',
        base_name => 'FirstPageNumber',
        description => 'Represents the first page number that will be used when this sheet is printed.',
        format => '',
        read_only => '',
    },
    'fit_to_pages_tall' => {
        datatype => 'int',
        base_name => 'FitToPagesTall',
        description => 'Represents the number of pages tall the worksheet will be scaled to when it\'s printed. The default value is 1.',
        format => '',
        read_only => '',
    },
    'fit_to_pages_wide' => {
        datatype => 'int',
        base_name => 'FitToPagesWide',
        description => 'Represents the number of pages wide the worksheet will be scaled to when it\'s printed. The default value is 1.',
        format => '',
        read_only => '',
    },
    'footer_margin' => {
        datatype => 'number',
        base_name => 'FooterMargin',
        description => 'Represents the distance from the bottom of the page to the footer, in unit of centimeters.',
        format => '',
        read_only => '',
    },
    'header_margin' => {
        datatype => 'number',
        base_name => 'HeaderMargin',
        description => 'Represents the distance from the top of the page to the header, in unit of centimeters.',
        format => '',
        read_only => '',
    },
    'is_auto_first_page_number' => {
        datatype => 'boolean',
        base_name => 'IsAutoFirstPageNumber',
        description => 'Indicates whether the first the page number is automatically assigned.',
        format => '',
        read_only => '',
    },
    'is_hf_align_margins' => {
        datatype => 'boolean',
        base_name => 'IsHFAlignMargins',
        description => 'Indicates whether header and footer margins are aligned with the page margins. If this property is true, the left header and footer will be aligned with the left margin, and the right header and footer will be aligned with the right margin. This option is enabled by default.',
        format => '',
        read_only => '',
    },
    'is_hf_diff_first' => {
        datatype => 'boolean',
        base_name => 'IsHFDiffFirst',
        description => 'True means that the header/footer of the first page is different with other pages.',
        format => '',
        read_only => '',
    },
    'is_hf_diff_odd_even' => {
        datatype => 'boolean',
        base_name => 'IsHFDiffOddEven',
        description => 'True means that the header/footer of the odd pages is different with odd pages.',
        format => '',
        read_only => '',
    },
    'is_hf_scale_with_doc' => {
        datatype => 'boolean',
        base_name => 'IsHFScaleWithDoc',
        description => 'Indicates whether header and footer are scaled with document scaling. Only applies for Excel 2007.',
        format => '',
        read_only => '',
    },
    'is_percent_scale' => {
        datatype => 'boolean',
        base_name => 'IsPercentScale',
        description => 'If this property is False, the FitToPagesWide and FitToPagesTall properties control how the worksheet is scaled.',
        format => '',
        read_only => '',
    },
    'left_margin' => {
        datatype => 'number',
        base_name => 'LeftMargin',
        description => 'Represents the size of the left margin, in unit of centimeters.',
        format => '',
        read_only => '',
    },
    'order' => {
        datatype => 'string',
        base_name => 'Order',
        description => 'Represents the order that Microsoft Excel uses to number pages when printing a large worksheet.',
        format => '',
        read_only => '',
    },
    'orientation' => {
        datatype => 'string',
        base_name => 'Orientation',
        description => 'Represents page print orientation.',
        format => '',
        read_only => '',
    },
    'paper_size' => {
        datatype => 'string',
        base_name => 'PaperSize',
        description => 'Represents the size of the paper.',
        format => '',
        read_only => '',
    },
    'print_area' => {
        datatype => 'string',
        base_name => 'PrintArea',
        description => 'Represents the range to be printed.',
        format => '',
        read_only => '',
    },
    'print_comments' => {
        datatype => 'string',
        base_name => 'PrintComments',
        description => 'Represents the way comments are printed with the sheet.',
        format => '',
        read_only => '',
    },
    'print_copies' => {
        datatype => 'int',
        base_name => 'PrintCopies',
        description => 'Get and sets number of copies to print.',
        format => '',
        read_only => '',
    },
    'print_draft' => {
        datatype => 'boolean',
        base_name => 'PrintDraft',
        description => 'Represents if the sheet will be printed without graphics.',
        format => '',
        read_only => '',
    },
    'print_errors' => {
        datatype => 'string',
        base_name => 'PrintErrors',
        description => 'Specifies the type of print error displayed.',
        format => '',
        read_only => '',
    },
    'print_gridlines' => {
        datatype => 'boolean',
        base_name => 'PrintGridlines',
        description => 'Represents if cell gridlines are printed on the page.',
        format => '',
        read_only => '',
    },
    'print_headings' => {
        datatype => 'boolean',
        base_name => 'PrintHeadings',
        description => 'Represents if row and column headings are printed with this page.',
        format => '',
        read_only => '',
    },
    'print_quality' => {
        datatype => 'int',
        base_name => 'PrintQuality',
        description => 'Represents the print quality.',
        format => '',
        read_only => '',
    },
    'print_title_columns' => {
        datatype => 'string',
        base_name => 'PrintTitleColumns',
        description => 'Represents the columns that contain the cells to be repeated on the left side of each page.',
        format => '',
        read_only => '',
    },
    'print_title_rows' => {
        datatype => 'string',
        base_name => 'PrintTitleRows',
        description => 'Represents the rows that contain the cells to be repeated at the top of each page.',
        format => '',
        read_only => '',
    },
    'right_margin' => {
        datatype => 'number',
        base_name => 'RightMargin',
        description => 'Represents the size of the right margin, in unit of centimeters.',
        format => '',
        read_only => '',
    },
    'top_margin' => {
        datatype => 'number',
        base_name => 'TopMargin',
        description => 'Represents the size of the top margin, in unit of centimeters.',
        format => '',
        read_only => '',
    },
    'zoom' => {
        datatype => 'int',
        base_name => 'Zoom',
        description => 'Represents the scaling factor in percent. It should be between 10 and 400.',
        format => '',
        read_only => '',
    },
    'header' => {
        datatype => 'ARRAY[PageSection]',
        base_name => 'Header',
        description => 'Represents the page header.',
        format => '',
        read_only => '',
    },
    'footer' => {
        datatype => 'ARRAY[PageSection]',
        base_name => 'Footer',
        description => 'Represents the page footor.',
        format => '',
        read_only => '',
    },
});

__PACKAGE__->swagger_types({
    'black_and_white' => 'boolean',
    'bottom_margin' => 'number',
    'center_horizontally' => 'boolean',
    'center_vertically' => 'boolean',
    'first_page_number' => 'int',
    'fit_to_pages_tall' => 'int',
    'fit_to_pages_wide' => 'int',
    'footer_margin' => 'number',
    'header_margin' => 'number',
    'is_auto_first_page_number' => 'boolean',
    'is_hf_align_margins' => 'boolean',
    'is_hf_diff_first' => 'boolean',
    'is_hf_diff_odd_even' => 'boolean',
    'is_hf_scale_with_doc' => 'boolean',
    'is_percent_scale' => 'boolean',
    'left_margin' => 'number',
    'order' => 'string',
    'orientation' => 'string',
    'paper_size' => 'string',
    'print_area' => 'string',
    'print_comments' => 'string',
    'print_copies' => 'int',
    'print_draft' => 'boolean',
    'print_errors' => 'string',
    'print_gridlines' => 'boolean',
    'print_headings' => 'boolean',
    'print_quality' => 'int',
    'print_title_columns' => 'string',
    'print_title_rows' => 'string',
    'right_margin' => 'number',
    'top_margin' => 'number',
    'zoom' => 'int',
    'header' => 'ARRAY[PageSection]',
    'footer' => 'ARRAY[PageSection]',
});

__PACKAGE__->attribute_map({
    'black_and_white' => 'BlackAndWhite',
    'bottom_margin' => 'BottomMargin',
    'center_horizontally' => 'CenterHorizontally',
    'center_vertically' => 'CenterVertically',
    'first_page_number' => 'FirstPageNumber',
    'fit_to_pages_tall' => 'FitToPagesTall',
    'fit_to_pages_wide' => 'FitToPagesWide',
    'footer_margin' => 'FooterMargin',
    'header_margin' => 'HeaderMargin',
    'is_auto_first_page_number' => 'IsAutoFirstPageNumber',
    'is_hf_align_margins' => 'IsHFAlignMargins',
    'is_hf_diff_first' => 'IsHFDiffFirst',
    'is_hf_diff_odd_even' => 'IsHFDiffOddEven',
    'is_hf_scale_with_doc' => 'IsHFScaleWithDoc',
    'is_percent_scale' => 'IsPercentScale',
    'left_margin' => 'LeftMargin',
    'order' => 'Order',
    'orientation' => 'Orientation',
    'paper_size' => 'PaperSize',
    'print_area' => 'PrintArea',
    'print_comments' => 'PrintComments',
    'print_copies' => 'PrintCopies',
    'print_draft' => 'PrintDraft',
    'print_errors' => 'PrintErrors',
    'print_gridlines' => 'PrintGridlines',
    'print_headings' => 'PrintHeadings',
    'print_quality' => 'PrintQuality',
    'print_title_columns' => 'PrintTitleColumns',
    'print_title_rows' => 'PrintTitleRows',
    'right_margin' => 'RightMargin',
    'top_margin' => 'TopMargin',
    'zoom' => 'Zoom',
    'header' => 'Header',
    'footer' => 'Footer',
});

__PACKAGE__->mk_accessors(keys %{__PACKAGE__->attribute_map});

1;
