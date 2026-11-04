# Board Planner Homebrew tap

```bash
brew tap rafalpodles/tap
brew trust --cask rafalpodles/tap/board-planner-worker
brew install --cask rafalpodles/tap/board-planner-worker
```

Homebrew loads a cask from a third-party tap only once you trust it, hence the second line.

Installs **Board Planner Worker**, the menu bar app that runs [Board Planner](https://board-planner.com) tasks with a coding agent on this Mac. It is signed and notarised, and carries the worker inside it. Homebrew installs `node` with it, because the worker is a Node.js program.

Set it up from its menu bar panel, as described in [Execution workers](https://board-planner.com/docs/ai/execution-workers/). Upgrade with `brew upgrade --cask rafalpodles/tap/board-planner-worker`.

The cask follows each [release](https://github.com/rafalpodles/board-planner/releases): a scheduled workflow reads the latest release and its `SHA256SUMS` and commits the new version.
