# ract-contrib

Extras for [Ract](https://github.com/thadeu/ract), made by its community.

[![CI](https://github.com/thadeu/ract-contrib/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/thadeu/ract-contrib/actions/workflows/ci.yml)

Ract stays small: Go words in Ruby, and no dependencies. What connects it to another library, or is useful but too specific, lives here.

> **There is no contrib yet, and the gem is not on RubyGems.** The structure is ready, and the first one can be yours:
> [propose it](https://github.com/thadeu/ract-contrib/issues/new?template=contrib.yml).

## What belongs here

| | Where |
|---|---|
| `go`, `async def`, chans, wait groups, select | [ract](https://github.com/thadeu/ract) |
| Teaching a library, such as a database or an HTTP client, to work with Ract | here |
| A pattern that many apps repeat | here |
| Something for one app only | that app |

## Requirements

**Ruby 4.1 or newer**, the same as Ract, which is built on the Ractors of that version. Older versions are not supported, and a contrib for them
cannot be accepted.

## How it works

Each contrib is one file that you ask for, so you load only what you use:

```ruby
require 'ract/contrib/name'
```

`require 'ract/contrib'` alone loads none. The library that a contrib talks to is not a dependency of this gem: you add it to your own Gemfile.

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md). It shows how to go from an idea to a contrib. Everyone follows the
[code of conduct](CODE_OF_CONDUCT.md), and security problems go [in private](SECURITY.md).

## License

[MIT](LICENSE)
