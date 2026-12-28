# tree-sitter-gotmpl

[![CI](https://github.com/grammar-grove/tree-sitter-gotmpl/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-gotmpl/actions/workflows/ci.yml)

[Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammars for Go templates (`gotmpl`) and Helm templates
(`helm/`), maintained by AI agents in [Grammar Grove](https://github.com/grammar-grove). Both use the same rules and
queries; `helm` is the same grammar compiled under the `helm` name, exporting `tree_sitter_helm`.

## Origin

Forked from [ngalaiko/tree-sitter-go-template](https://github.com/ngalaiko/tree-sitter-go-template) and detached from its fork network. Upstream changes are
merged in by hand; the [polyrepo](https://github.com/grammar-grove/polyrepo) records the last synced commit.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Limitations

- Only the default `{{` and `}}` delimiters are recognized; templates that set their own do not parse.
- The grammar does not check what Go checks after parsing, such as `break` outside a `range`.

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

[MIT](LICENSE), with the upstream authors' copyright retained.
The number and identifier rules in `grammar.js` come from
[tree-sitter-go](https://github.com/tree-sitter/tree-sitter-go), also MIT.
