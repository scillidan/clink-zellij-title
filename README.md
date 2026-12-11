# clink-zellij-title

[Zellij](https://zellij.dev) 0.46 names a tab after its pane title. This plugin sets the title from the current directory on every prompt, so the tab follows `cd`. It does nothing outside a Zellij session.

It does not inject [Clink](https://chrisant996.github.io/clink). Clink must already be in the pane — with bare `cmd.exe` panes, `clink autorun install [-- --profile <profile_dir>]` is the usual way. If Clink is not injected, this script never loads.

Authors: DeepSeek-V4.1-Flash🧙‍♂️, Hy4🧙‍♂️, scillidan🤡

## Install

```cmd
scoop bucket add scripts https://github.com/scillidan/scoop-scripts
scoop install scripts/clink-zellij-title
```