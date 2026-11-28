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

package AsposeCellsCloud::DataSource;

use strict;
use warnings;
use Carp qw(croak);

# Abstract base class for readable spreadsheet sources.
sub new {
    my ($class) = @_;
    return bless {}, $class;
}

sub read_bytes {
    croak("read_bytes must be implemented by a DataSource subclass");
}

package AsposeCellsCloud::DataSink;

use strict;
use warnings;
use Carp qw(croak);

# Abstract base class for writable spreadsheet sinks.
sub new {
    my ($class) = @_;
    return bless {}, $class;
}

sub write_bytes {
    croak("write_bytes must be implemented by a DataSink subclass");
}

package AsposeCellsCloud::FilePathSource;

use strict;
use warnings;
use Carp qw(croak);
our @ISA = ('AsposeCellsCloud::DataSource');

sub new {
    my ($class, $path) = @_;
    croak("path is required") unless defined $path && length $path;
    return bless { path => $path }, $class;
}

sub path { $_[0]->{'path'} }

sub read_bytes {
    my ($self) = @_;
    open(my $fh, '<:raw', $self->{'path'})
        or croak("cannot open data source '$self->{'path'}': $!");
    local $/;
    my $data = <$fh>;
    close($fh);
    return defined $data ? $data : '';
}

package AsposeCellsCloud::BytesSource;

use strict;
use warnings;
use Carp qw(croak);
our @ISA = ('AsposeCellsCloud::DataSource');

sub new {
    my ($class, $data) = @_;
    croak("bytes are required") unless defined $data;
    my $bytes = ref($data) eq 'SCALAR' ? $$data : $data;
    return bless { bytes => defined $bytes ? $bytes : '' }, $class;
}

sub read_bytes { $_[0]->{'bytes'} }

package AsposeCellsCloud::ReaderSource;

use strict;
use warnings;
use Carp qw(croak);
our @ISA = ('AsposeCellsCloud::DataSource');

sub new {
    my ($class, $reader) = @_;
    croak("reader is required") unless defined $reader;
    return bless { reader => $reader }, $class;
}

sub read_bytes {
    my ($self) = @_;
    my $reader = $self->{'reader'};
    if (ref($reader) eq 'GLOB') {
        local $/;
        my $data = <$reader>;
        return defined $data ? $data : '';
    }
    if (ref($reader) && $reader->can('read')) {
        my $data = $reader->read();
        return defined $data ? $data : '';
    }
    croak("unsupported reader: " . (ref($reader) || 'scalar'));
}

package AsposeCellsCloud::FilePathSink;

use strict;
use warnings;
use Carp qw(croak);
our @ISA = ('AsposeCellsCloud::DataSink');

sub new {
    my ($class, $path) = @_;
    croak("path is required") unless defined $path && length $path;
    return bless { path => $path }, $class;
}

sub path { $_[0]->{'path'} }

sub write_bytes {
    my ($self, $data) = @_;
    $data = '' unless defined $data;
    open(my $fh, '>:raw', $self->{'path'})
        or croak("cannot open data sink '$self->{'path'}': $!");
    print {$fh} $data;
    close($fh);
    return;
}

package AsposeCellsCloud::BytesSink;

use strict;
use warnings;
our @ISA = ('AsposeCellsCloud::DataSink');

sub new {
    my ($class) = @_;
    return bless { value => '' }, $class;
}

sub write_bytes {
    my ($self, $data) = @_;
    $self->{'value'} .= defined $data ? $data : '';
    return;
}

sub value    { $_[0]->{'value'} }
sub to_bytes { $_[0]->{'value'} }

package AsposeCellsCloud::WriterSink;

use strict;
use warnings;
use Carp qw(croak);
our @ISA = ('AsposeCellsCloud::DataSink');

sub new {
    my ($class, $writer) = @_;
    croak("writer is required") unless defined $writer;
    return bless { writer => $writer }, $class;
}

sub write_bytes {
    my ($self, $data) = @_;
    $data = '' unless defined $data;
    my $writer = $self->{'writer'};
    if (ref($writer) eq 'GLOB') {
        binmode($writer);
        print {$writer} $data;
        return;
    }
    if (ref($writer) && $writer->can('write')) {
        $writer->write($data);
        return;
    }
    croak("unsupported writer: " . (ref($writer) || 'scalar'));
}

1;
