# Homebrew tap

Casks for Ruben Catalao's Mac apps.

| App | Install |
|---|---|
| [Col](https://getcol.vercel.app), the notch, made useful | `brew install --cask ruben4reall/tap/col` |
| [Pli](https://getpli.vercel.app), the iPhone Duo fold on your MacBook | `brew install --cask ruben4reall/tap/pli` |
| [Postern](https://getpostern.vercel.app), the Proton Mail MCP server | `brew install --cask ruben4reall/tap/postern` |

All three update themselves through Sparkle; `brew upgrade --cask --greedy <name>` works too. Col's cask also links the
`colctl` command (and `islet`, its name before 2.0). Col was called Islet before 2.0.0. Souffleur is now the prompter of
Col, and Tiroir its menu bar drawers: their casks are deprecated and point to `col`. Source and issues:
[ruben4reall/col](https://github.com/ruben4reall/col), [ruben4reall/pli](https://github.com/ruben4reall/pli),
[ruben4reall/postern](https://github.com/ruben4reall/postern).

Col, Pli and Postern are not affiliated with Apple, nor Postern with Proton AG.
