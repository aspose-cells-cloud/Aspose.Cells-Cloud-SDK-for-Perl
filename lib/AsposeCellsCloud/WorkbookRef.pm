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

package AsposeCellsCloud::WorkbookRef;

use strict;
use warnings;
use Carp qw(croak);
use Exporter 'import';

our @EXPORT_OK = qw(new_workbook_ref);

sub new {
    my ($class, %args) = @_;
    croak("workbook name is required")
        unless defined $args{'name'} && length $args{'name'};

    return bless {
        name         => $args{'name'},
        folder       => defined $args{'folder'} ? $args{'folder'} : '',
        storage_name => defined $args{'storage_name'} ? $args{'storage_name'} : '',
    }, $class;
}

sub name         { $_[0]->{'name'} }
sub folder       { $_[0]->{'folder'} }
sub storage_name { $_[0]->{'storage_name'} }

# Creates a WorkbookRef for the given cloud file name.
sub new_workbook_ref {
    my ($name, %args) = @_;
    return __PACKAGE__->new(name => $name, %args);
}

1;
