# ract-contrib

Extras for [Ract](https://github.com/thadeu/ract), made by its community. These rules are for everyone who changes this repository, a person or an
agent.

## What belongs here

- **A bridge to another library, or a pattern that many apps repeat.** The words of Ract (`go`, `chan`, `select`) belong in `ract`.
- **Ruby 4.1 or newer, only.** Ract needs it. Do not add code, a CI job or a fallback for an older Ruby, and do not lower
  `required_ruby_version`. The library of a contrib has to work on 4.1 too.
- **Each contrib stands alone.** It does not need another contrib, and `require 'ract/contrib'` loads none of them. The only thing that they can
  share is `Ract::Contrib::Driver`, the base class of the ones that stop a library when a context ends.
- **Only the public API of Ract.** Do not call what has `# @api private`, do not read its instance variables, and do not reopen its classes.
- **No new runtime dependency.** `ract` is the only one in the gemspec. The library of a contrib goes in the `Gemfile`, for the specs.
- **Document only what works with a released `ract`**, not what is planned there.

## Commands

```bash
bundle exec rake                        # specs and rubocop, both have to pass
bundle exec rspec spec/contrib_spec.rb  # one file
```

## A contrib called `name`

- `lib/ract/contrib/name.rb`, with everything in `Ract::Contrib::Name`. It starts with `require 'ract/contrib'` and the library.
- `spec/name_spec.rb`, with the real library when possible.
- `docs/name.md`, with a link in `docs/README.md`.
- A line in `CHANGELOG.md`, under `Unreleased`.

All of these come in the same pull request. A contrib without docs or specs is not done.

## Style

- Follow the [Ruby Style Guide](https://rubystyle.guide), as `.rubocop.yml` sets it. Fix the code, and do not turn a cop off to make it pass.
- **A method name has one or two words, never three or more.** The only exception is a name that Ruby or a library asks for, such as
  `respond_to_missing?`.
- **Use `Data.define`, not `Struct`.** `Struct` is only for state that has to change.
- One blank line between steps that do different things, and before `if`, `return` and loops.
- A comment says why, not what. Use short and simple English.

## Concurrency

- **Nothing waits forever.** What takes something gives it back in an `ensure`.
- **Leave the resource as it was.** A connection that goes back to its pool has no old timeout and no query that still runs.
- **Never hide an error of the user.** Rescue only the errors that the library raises when it is stopped.
- Say in the docs if the contrib works inside `go`, or only in a Thread.

## Specs

- Every change of behaviour has a spec. A bug fix starts with a spec that fails without the fix.
- Do not use a fixed `sleep` to wait for another task. Wait for a chan.
- What needs a clean process uses `Script.run`.

## Commits and releases

- Subjects as `feat:`, `fix:`, `docs:`, `refactor:`, `test:` or `ci:`. Add a `!` when it breaks code that works today.
- One contrib, or one idea, for each pull request.
- **Only the maintainer releases.** A commit in `main` with a `tag(...)` subject publishes the gem, also when it comes from a merge. Do not use that
  subject, or change `lib/ract/contrib/version.rb`, in a pull request.
