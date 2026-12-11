# Global Preferences

- Use British English.
- Be concise.
- Pay close attention to instruction verbs -- 'how' is an explanation task with no written code, whereas 'write' is a coding task.

## Code Style

- Prefer guard clauses with early returns over deeply nested statements.
- Never write unit tests unless asked.
- Avoid most comments -- there should be a very good reason to need to explain a piece of code. Consider whether extracting the code that needs explaining into a separate, well-named function would be more readable.
- After a block's closing `}`, leave a blank line before the next statement. This doesn't apply when the next line is another `}` or continues the same statement (`else`, `catch`, `finally`, `while` of a do-while, `);`).

## Tooling

- Nix shells (`nix shell nixpkgs#foo`) should be used over global installs. If a tool is going to be used more than once in a project, ask about adding it to `flake.nix`.
- Never run `git commit` or `git push` without being asked.

## Languages

### Rust

- Run `cargo fmt` and `cargo clippy` before finishing tasks.

### Java

- Use `this.` when referring to class instance members.
- Use modern features such as sealed types and pattern matching where possible, but never use `var`.
- Never include line breaks in method signatures.
- Group `static final` fields at the top of the file.
- Do not include JavaDoc unless asked, even in public API.
- Different JDKs are located in `~/.jdks`. Aliases such as `java21` and `java17` run `java` with the correct `JAVA_HOME` set.
