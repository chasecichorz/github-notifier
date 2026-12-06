# GitHub Notifier

GitHub Notifier tells you what people do in your GitHub repositories, and
lets you answer from the same window. It is built for screen readers and
the keyboard: everything is a list, a text box or a button with a name.

It watches every repository on the account you are signed in to with gh,
GitHub's command line program. In other people's repositories it follows
the pull requests you sent there this year. There is nothing to set up
per repository and no token to paste.

## What it tells you about

- Pushes, with what each change says and which files changed
- Pull requests: opened, updated, merged, closed
- Your own pull requests being merged or closed, in any repository, even
  when you merged them yourself
- In a repository that isn't yours: only what happens to the pull
  requests you sent there. They are merged, closed, reviewed or
  commented on. What other people do in that project is not told, or a
  busy project would never stop talking.
- Reviews, approvals and comments
- Issues: opened, closed, reopened
- New and deleted branches and tags, and releases
- Forks, stars, and new collaborators

When something new happens, the window opens with the newest thing first,
and your screen reader says how many new things there are and what the
first one is. If you would rather not have a window open by itself, choose
a desktop notification in Settings. The notification says how many things
you haven't read yet, what came in just now, and how many more are
waiting. They count as read once you have opened the window and hidden it
again, or pressed Mark all as read.

## What you can do from the window

- Activity list (Alt+A): arrow through what happened. Enter opens the
  selected thing on GitHub.
- Details (Alt+D): the whole text of the selected thing, such as a pull
  request's description or a comment.
- Open on GitHub (Alt+O)
- Explain in plain English (Alt+X): Claude reads the code changes of a push
  or pull request and says what they do and whether anything looks risky.
  This needs Claude Code, the claude program, and is left out without it.
- Comment (Alt+M), Approve (Alt+V), Merge (Alt+R) and Close it (Alt+L), for
  pull requests and issues. Merge, Approve and Close ask first.
- Mark all as read (Alt+E): nothing in the list is called New any more.
  Hiding the window does this too.
- Remove from list (Alt+T, or Delete in the list): takes the selected thing
  off the list once you have dealt with it. It won't come back.
- Clear the list (Alt+I): takes everything off the list. It asks first.
- Copy link (Alt+K), Check now (Alt+N), Settings (Alt+S)
- Hide this window (Alt+H, or Escape): it keeps watching.
- Stop watching and quit (Alt+Q)

## Settings

- Watch my own repositories, or every repository I can change.
- Also tell me about pull requests I sent to other people's
  repositories. On at first. To hear everything that happens in a
  repository you can change but don't own, choose "every repository I
  can change" above.
- Open the window when something new happens, or only show a notification.
- How often to look: from every minute to every hour.
- Plain-English explanations: when I press Explain, for every push and
  pull request, or never.
- Also tell me about what I do myself. Off at first.
- Tell me about automatic accounts, such as GitHub Actions. On at first.
- Repositories to leave out.
- What to call people: for example jsmith=Jane, and the window says Jane.

## What you need

- Linux with a desktop
- Python 3 with GTK 3 (python3-gi on Debian and Ubuntu, python3-gobject on
  Fedora, python-gobject on Arch)
- gh, signed in: run `gh auth login` once in a terminal

## Installing

    git clone https://github.com/chasecichorz/github-notifier
    cd github-notifier
    ./install.sh

That installs it for your account only and starts it at every login.
`./install.sh --remove` takes it away again.

On NixOS, `package.nix` is a package: `pkgs.callPackage ./package.nix { }`.

## Commands

    github-notifier               open the window (and start watching)
    github-notifier --background  start watching without a window
    github-notifier --check       look for new activity right now
    github-notifier --quit        stop watching

## Good to know

- GitHub's activity feed runs a little behind, from half a minute to a few
  minutes. So this is close to live, not instant.
- It watches up to 60 repositories, the most recently active first, and
  skips archived ones and ones with no pushes in a year.
- The first time it runs, it lists the latest activity as history and tells
  you only about what happens from then on. The same goes for a
  repository it starts to watch later.
- It never changes anything on GitHub unless you press Comment, Approve,
  Merge or Close and confirm.
- An explanation sends that change's code to Claude. With the setting on
  "when I press Explain", nothing is sent until you press it.
- Settings are in `~/.config/github-notifier/config.json`. What has been
  shown is in `~/.local/state/github-notifier/state.json`.

## Licence

GPL 3.0 or later. See LICENSE.
