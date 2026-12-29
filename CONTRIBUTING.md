# Contributing

Thank you for your help. A bug report, a better sentence in the docs and a new contrib are all welcome.

## Start

You need Ruby 4.1 or newer.

```bash
git clone https://github.com/thadeu/ract-contrib
cd ract-contrib
bundle install
bundle exec rake # specs and rubocop
```

## A new contrib

1. **Open an issue first**, with the [New contrib](https://github.com/thadeu/ract-contrib/issues/new?template=contrib.yml) form. We agree on the
   idea and on the words before you spend time on the code.
2. **Write it.** For a contrib called `name`:

   | File | Has |
   |---|---|
   | `lib/ract/contrib/name.rb` | the code, in `Ract::Contrib::Name` |
   | `spec/name_spec.rb` | the specs, with the real library when possible |
   | `docs/name.md` | the page, with a link in `docs/README.md` |
   | `Gemfile` | the library, for the specs |
   | `CHANGELOG.md` | a line under `Unreleased` |

3. **Open the pull request**, with only that contrib in it.

## What we look for

- It works on Ruby 4.1 or newer, and so does the library that it is for. We cannot accept support for an older Ruby, because Ract does not run
  there.
- It uses only the public methods of Ract. If you need more, open an issue in [ract](https://github.com/thadeu/ract/issues).
- It adds no runtime dependency, and changes nothing until someone asks for it.
- It is small, and its words are the ones of Ract.
- Someone can take care of it. Tell us in the issue if that is you.

The rules for the code are in [AGENTS.md](AGENTS.md). They are for people too.

## With an AI agent

You can use one. `AGENTS.md` and `CLAUDE.md` tell it the rules. You are the author: read every line, run the specs, and be ready to explain the
change.

## Releases

Only the maintainer releases. A commit in `main` with a `tag(...)` subject publishes the gem, so do not use that subject in a pull request, and do
not change `version.rb`.
