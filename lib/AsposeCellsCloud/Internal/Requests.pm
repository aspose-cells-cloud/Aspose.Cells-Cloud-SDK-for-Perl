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

package AsposeCellsCloud::Internal::Requests;

use strict;
use warnings;
use Carp qw(croak);
use Module::Runtime qw(use_module);

use Exporter 'import';
our @EXPORT_OK = qw(load_request_class);

my %CACHE;

# Loads "AsposeCellsCloud::Request::<Operation>Request" and returns its class
# name.  Generated request modules are ordinary Perl packages, so no file
# scanning or dynamic path juggling is required (unlike Python).
sub load_request_class {
    my ($operation) = @_;
    croak("operation name is required") unless defined $operation && length $operation;

    return $CACHE{$operation} if $CACHE{$operation};

    my $module = 'AsposeCellsCloud::Request::' . $operation . 'Request';
    use_module($module);
    $CACHE{$operation} = $module;
    return $module;
}

1;
