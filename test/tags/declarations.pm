package Shop::Counter;
#       ^ definition.module
use parent -norequire, 'Shop::Base';
#   ^ reference.module
#                       ^ reference.class
use constant MAX_COUNT => 10;
#            ^ definition.constant
use constant { MIN_COUNT => 0, STEP => 1 };
#              ^ definition.constant
#                              ^ definition.constant
our $VERSION = '1.0';
#   ^ definition.variable
our @ISA = ('Shop::Base');
#            ^ reference.class
our ($instances, %registry);
#    ^ definition.variable
#                ^ definition.variable

sub increment {
#   ^ definition.function
    my ($self, $step) = @_;
    $self->{count} = clamp($step);
#                    ^ reference.call
    $self->report();
#          ^ reference.call
    printf "count: %d\n", $self->{count};
#   ^ reference.call
}

class Shop::Entry 1.0 :isa(Shop::Counter) {
#     ^ definition.class
#                          ^ reference.class
    field $label :param = 'entry';
#         ^ definition.field
    field @marks;
#         ^ definition.field

    method describe {
#          ^ definition.method
        return sprintf '%s', $label;
#              ^ reference.call
    }
}
