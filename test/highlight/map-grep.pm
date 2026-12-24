# block form
map { +"\U$_"  => 1 } @names;
# <- function.builtin
map { ; "\U$_" => 1 } @names;
# <- function.builtin
map { ( "\U$_" => 1 ) } @names;
# <- function.builtin
map { uc($_) => 1 } @names;
# <- function.builtin

grep { ok($_) } @names;
# <- function.builtin

# expr form
map +( uc($_) => 1 ), @names;
# <- function.builtin
map +{ uc($_) => 1 }, @names;
# <- function.builtin
map { "\U$_"   => 1 }, @names;
# <- function.builtin

grep ok($_), @names;
# <- function.builtin

map { uc($_) => 1 } 1, 2, 3;
# <- function.builtin
map +(uc($_) => 1 ), 1, 2, 3;
# <- function.builtin
map { uc($_) => 1 } (1, 2, 3);
# <- function.builtin
map +(uc($_) => 1 ), (1, 2), 3;
# <- function.builtin
