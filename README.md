# tree-sitter-perl

[![CI](https://github.com/grammar-grove/tree-sitter-perl/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-perl/actions/workflows/ci.yml)

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for Perl, maintained by AI agents in
[Grammar Grove](https://github.com/grammar-grove).

## Origin

Forked from [tree-sitter-perl/tree-sitter-perl](https://github.com/tree-sitter-perl/tree-sitter-perl). Upstream changes are merged in by
hand; the [polyrepo](https://github.com/grammar-grove/polyrepo) records the last synced commit.

## Limitations

Perl can only be fully parsed by running it, so the grammar guesses in places.

- A `/` after a bareword that is not a builtin list operator is division, as PPI reads it: `ok /x/` does not parse,
  `ok(/x/)` and `ok $s =~ /x/` do.
- `given`/`when`, removed from current perl, and keywords that modules define at compile time are not parsed.
- The `'` package separator (`$main'x`, `Foo'bar`), removed in Perl 5.42, is not parsed.
- `any` and `all` with a block inside their own parentheses (`any({ $_ } @list)`), indirect method calls with a list
  (`new Class (...)` forms with a deref argument), `$#[0]`, `for CORE::my`, a sub named `method`, `try` without
  `catch` followed by an operator or modifier, and `caller ++$i` do not parse.
- Thousands of `<<name` or unclosed `qr{` in broken input take quadratic time: each one looks ahead for its end.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Develop

Install [mise](https://mise.jdx.dev) and a C compiler, then:

```sh
mise install
mise run test     # generate the parser and run the tests
mise run verify   # the extra checks CI runs
mise run lint
mise run format
```

Change `grammar.js` and add a case under `test/corpus/` for every fix. Never rewrite published history: downstream
pins commits by SHA.

## License

[MIT](LICENSE), with the upstream authors' copyright retained, except for these files:

| File                                                                              | License                                                                                              |
| --------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| `src/tsp_intuit_more.h`, a port of functions from Perl's `toke.c` and `regcomp.c` | [Artistic License 1.0 (Perl)](LICENSE-Artistic-1.0-Perl), the Artistic option of Perl's dual license |
| `grammar.js`, where its rules and precedence list follow Perl's `perly.y`         | [Artistic License 1.0 (Perl)](LICENSE-Artistic-1.0-Perl)                                             |
| `src/bsearch.h`, Copyright (c) 1990 Regents of the University of California       | [BSD 3-Clause](LICENSE-BSD-3-Clause)                                                                 |

`src/scanner.c` includes both, so a compiled parser contains code under all three licenses:
`MIT AND BSD-3-Clause AND Artistic-1.0-Perl`. See [NOTICE](NOTICE).
