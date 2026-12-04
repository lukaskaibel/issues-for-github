<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="Design/icon-dark.png">
    <img src="Design/icon.png" width="128" height="128" alt="Issues app icon">
  </picture>
</p>

<h1 align="center">Issues</h1>

<p align="center">
  <b>A fast, native app for GitHub Issues on Mac, iPhone and iPad</b>: built like Mail and Notes, with the board, pickers and keys of Linear.<br>
  Everything stays in GitHub, so teammates who don't use the app notice nothing.
</p>

<p align="center">
  <a href="https://apps.apple.com/app/id6819589759">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="Website/images/app-store/en-dark.svg">
      <img alt="Download on the App Store" src="Website/images/app-store/en-light.svg" height="48">
    </picture>
  </a>
</p>

<p align="center">
  <img alt="Platform: macOS 27 or later" src="https://img.shields.io/badge/macOS-27%2B-111214">
  <img alt="Platform: iOS and iPadOS 27 or later" src="https://img.shields.io/badge/iOS%20%26%20iPadOS-27%2B-111214">
  <img alt="Apple silicon" src="https://img.shields.io/badge/Apple%20silicon-native-111214">
  <img alt="Swift 6" src="https://img.shields.io/badge/Swift-6-F05138">
  <a href="#license"><img alt="License: GPLv3" src="https://img.shields.io/badge/license-GPLv3-5B63D3"></a>
  <a href="CHANGELOG.md"><img alt="Version 1.1.0" src="https://img.shields.io/badge/version-1.1.0-5B63D3"></a>
</p>

<p align="center">
  <a href="#a-quick-tour"><b>Tour</b></a> &nbsp;·&nbsp;
  <a href="#iphone-and-ipad"><b>iPhone and iPad</b></a> &nbsp;·&nbsp;
  <a href="#getting-started"><b>Getting started</b></a> &nbsp;·&nbsp;
  <a href="#using-it"><b>Shortcuts</b></a> &nbsp;·&nbsp;
  <a href="CHANGELOG.md"><b>Changelog</b></a> &nbsp;·&nbsp;
  <a href="https://lukaskaibel.github.io/issues-for-github/"><b>Website</b></a>
</p>

<br>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/hero-dark.webp">
  <img alt="Issues showing a GitHub Project as a board, with Backlog, Todo, In Progress and In Review columns; in In Progress, two sub-issues hang under their parent" src="Design/screenshots/hero-light.webp">
</picture>

> **New in 1.1: the board on iPhone.** One column at a time with every column in a strip over it, your projects
> first with pins on Home, a quieter board on every device, and sub-issues as a tree.
> [See it below.](#iphone-and-ipad)

> **Version 1.1** covers the daily work with issues and the planning around it, on the Mac, iPhone and iPad: boards,
> lists and views, the Inbox, due dates, sub-issues and blockers, milestones, epics and a roadmap, in nine languages.
> It is [in the App Store](https://apps.apple.com/app/id6819589759) for all three, free. You can also build it from
> source (five minutes, see below).

## Why

GitHub Issues holds the data most teams already have. Its interface is slow to drive: every status change is a
page load and a menu. This app puts a native, keyboard-first front end on the same data. It reads and writes
GitHub Projects, issues, sub-issues, labels, assignees and comments, and stores nothing anywhere else.

## A quick tour

The window is built the way Mail and Notes are: a sidebar, a toolbar with New Issue and the page's buttons, the
details of an issue in an inspector beside it, and Liquid Glass. What you click works the way Linear does: a status,
an assignee or a label opens its picker right where you clicked, ready to type in, and closes when you pick.

### A board you can pick up

The board is quiet: white cards on grey, without borders or lanes, an issue's type as a small square and its name,
labels as a dot and a name, and colour only where something needs you, such as a date that's due, an urgent issue or a blocker. Drag a card and it lifts off the board,
tilts with the motion and settles with a spring, while its neighbours make room. Press Esc mid-drag and it goes back
to where it came from. Pick several cards with ⌘-click, or hold ⌘ and drag across them, then drag one of them, and they
all go, together. The move shows in the same frame and reaches GitHub in the background.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/drag-dark.webp">
  <img alt="A card is dragged from In Progress to the end of In Review, taking the two sub-issues under it along, and Esc sends it back" src="Design/screenshots/drag-light.webp">
</picture>

Hold a card over the middle of another one for a moment and that issue lights up while the card says "Sub-issue of
#9": let go, and it becomes that issue's sub-issue, keeping its own status. Cards it only passes over on its way stay
as they are, and near a card's top or bottom edge it goes in between, as before. Rows of a list and issues in My
Issues go under another issue the same way, and so do cards on the iPhone and iPad boards.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/nest-dark.webp">
  <img alt="Issue #24 lifted out of Todo and held over the middle of #9 in In Progress: #9 is outlined and tinted, and the lifted card, a little smaller, says Sub-issue of #9" src="Design/screenshots/nest-light.webp">
</picture>

A sub-issue with the same status as its parent hangs right under it, indented, so a parent and the sub-issues you
work on with it read as one instead of as separate cards in the same column. The arrow on the parent folds them in. A
sub-issue whose parent has another status stays in its own column, under a quiet grey header with the parent's title,
number and status ("#9 · In Review") where the parent itself would stand, and its other sub-issues there join it. Over
two or more, a click on the header folds them; over a single one it opens the parent, as the header's right-click menu
does, and a click on the status changes the parent's status (Settings › Sub-issues turns that off). A card whose
sub-issues aren't under it stands on a small pile: one card for one sub-issue, two for two, three for more. When the
last one is done, the parent moves to Done by itself. The issues of an epic in the same column stand together the same
way, under the epic's name, a single one too; drag the name to another column and they all go.

Every property is one click away: click a card's priority, status, type, labels, assignees, due date or sub-issue count
and a dropdown opens right there. Type to filter, press a number to pick; the pick closes it, and so does another click on
what opened it. For several assignees or labels, tick their checkboxes or Shift-click them, and it stays open. Type a
label the repository doesn't have and **Create label “…”** makes it there, in one of GitHub's colours, and adds it.
Type a status the board doesn't have and **Create status “…”** makes it in the project's Status field on GitHub, next
to the statuses of its kind and in their colour, and moves the issue (or every picked one) into it. The **⋯** on the
highlighted status changes its icon and colour right there, without leaving the picker.
Pickers put what you chose lately at the very top, above a line, with the likeliest lit: give the next issue the same
parent, epic, label or assignee with one key. A choice made twice in a row stays on top even after a single pick of
another, so a run of issues under one parent isn't broken by the one that went elsewhere. Right-click a card for
everything at once: the menu has rows as big as the pickers' and a search field, so
typing "rev" finds Status › In Review, and Status, Priority, Assignee, Type, Labels, Due Date and Milestone open the same
pickers as a click on the card.

### Due dates that remind you

Press `D` and give an issue the day it is due: today, tomorrow, Friday, next week, a day in the month, or typed in a
few words ("fri", "in 3 days", "12.10."). Cards and rows show the date, orange on the day and red once it has passed.
On the day an issue assigned to you is due, your Mac, iPhone and iPad each remind you with a notification, whose
buttons start the issue, mark it done or move it to tomorrow. The date is the project's "Due date" field on GitHub,
so your team sees it there; GitHub's dates have no time of day, and the reminder comes at the time set in Settings.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/due-date-dark.webp">
  <img alt="The due date picker: Today, Tomorrow, Next week and In two weeks above a month to click a day in" src="Design/screenshots/due-date-light.webp">
</picture>

### Issues that read well

Descriptions are Markdown, edited in place: click and type. It types like a notes app: `⌘B` turns bold on and off,
`**` brings its closing pair and `##` makes a heading, Return continues a list and leaves bold text, `-` starts a
bullet and `- []` a checkbox, and a style's marks are kept and deleted as a pair; a change of style eases in. Tab and
↓ go from the title into the description, and ↑ at its top goes back. Sub-issues come
with a progress bar, the most urgent first and the done ones last, as rows of the list, whose parts open their
pickers and whose checkbox picks several, and the plus beside them adds a new one or an issue that exists already.
Drag one, or several picked ones, onto another issue on the page to put them under it. A
sub-issue with sub-issues of its own says how many of them are done, and the arrow beside it unfolds them under it,
level by level, as a tree. What blocks the issue and what it blocks are listed below, as rows too, with the × to take
one off where the checkbox stands. A blocked
issue carries a red flag with the number of the issue to finish first, as in `#5`, on its card, its list row and its
line among its parent's sub-issues. Comments sit below, with the field
for a new one at the bottom of the window (while you write, `⌘↵` beside its button says how to post without the
mouse), and status, priority, assignees, labels, parent and blockers are in the
inspector on the right (`⌃⌘I` hides it). It lists the fields of the issue's project too, those without
a value behind **n more fields**, and the other projects the issue is on, folded under their name and status. **Add to
project** puts the issue on another one, and the × takes it off, with a few seconds to undo. On iPhone and narrow iPad
windows the same is under **Projects**. Step to the next issue with the arrows in the toolbar.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/issue-dark.webp">
  <img alt="An issue with its description, six sub-issues of which four are done, one of them with two sub-issues of its own, the issue it blocks, and its properties in the inspector beside it" src="Design/screenshots/issue-light.webp">
</picture>

### Markdown that reads as GitHub draws it

A description always looks the way GitHub draws it, also while you write it: headings, lists, checklists that tick,
quotes and GitHub's alerts, code in colour, tables, Mermaid diagrams and maths. The Markdown shows only next to the
caret, faintly: it unfolds as the caret arrives and folds away when you move on, so a click puts the caret right where
you clicked in the finished text. A click into a table, a diagram or a formula brings up its source, with the diagram or formula drawn under it as
you type. Lists continue on Return, Tab nests them, and `⌘B`, `⌘I`, `⌘L` and the rest of the Format menu work as in
Notes. Comments are drawn the same way, and so is what you write in the comment field and a new issue. A link's address
hides behind a small pencil, and a code block has a button to copy it.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/markdown-dark.webp">
  <img alt="Issue #16 with its description drawn as on GitHub: a checklist with three of four boxes ticked, a Tip alert, a table and a Mermaid diagram, and the caret in the word bold with its stars showing faintly beside it" src="Design/screenshots/markdown-light.webp">
</picture>

### An inbox for what changed

The Inbox shows what happened that concerns you, as Linear's does: who assigned you, mentioned you, commented, asked
for your review or closed an issue you follow. It is GitHub's own notifications, so what you read or archive here is
read or done on github.com and on your other devices too. It reads like Mail: each entry with the person's picture,
what they did and the start of their comment, and archive, snooze and read in the toolbar. Pick one and its issue
opens beside the list, with what's new on top and the new comment marked; change it right there, and press S to put
one that's on none of your boards onto one. J and K move on, U marks read or unread, E archives and H snoozes until
later. Issues of yours that are due join the list on the day, and the morning after if they're still open, with the
reminder's buttons: Start, Mark as Done and Move to Tomorrow. So do issues your own account assigned you to outside
the app, with `gh`, a script or a coding agent signed in as you: GitHub never notifies you of those, so the app finds
them itself, and leaves out the ones you assigned yourself to in the app.

What lands where follows what an entry asks of you, not why GitHub sent it, as Mail sorts its mail into categories.
**Needs You**, where the Inbox opens, has your review, a mention, an assignment by someone else, a person writing on an
open issue or pull request of yours, and issues that are due. **From You** has what your own account assigned you to
outside the app, until it's closed; a coding agent opening a batch of issues makes one row that unfolds into them.
**Updates** has what was merged or closed, what bots and project automation did, and repositories you watch, and
**All** has everything. Only Needs You counts on the sidebar, the Dock and Home, so an agent working under your name
doesn't bury what people ask of you. On the Mac the four sit in the toolbar with their symbols and how many are unread,
on iPhone and iPad as pills above the list; `←` and `→` switch between them, and the app keeps the one you chose.
Settings (on iPhone and iPad, your account) has a switch for each, on your device only: the Inbox offers the ones
that are on and opens on the first of them, and with a single one left it is a plain list again. Under Badge you tick
which of them the number counts, so you can see several and count only Needs You, or From You as well.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/inbox-dark.webp">
  <img alt="The Inbox: notifications on the left, such as Kai Andersen assigned you and Theo Novak mentioned you, and the selected issue on the right with what's new since yesterday" src="Design/screenshots/inbox-light.webp">
</picture>

### Keyboard first

⌘K, or Search at the top of the sidebar, opens the command palette: every action, and a search across your issues.
Single keys act on the issue you hover or reach with the arrow keys: `S` status, `P` priority, `A` assignee, `T` type,
`L` labels, `D` due date, `I` assign to me.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/palette-dark.webp">
  <img alt="The command palette with actions for the selected issue and their single-key shortcuts" src="Design/screenshots/palette-light.webp">
</picture>

`C` starts a new issue wherever you are. Type the title, set its properties, and ⌘↵ creates it. On a project with no
repository yet, here and on iPhone and iPad, you choose one of yours for its first issue.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/new-issue-dark.webp">
  <img alt="The new-issue dialog with a title typed in and buttons for status, priority, assignee, labels, due date, milestone and iteration" src="Design/screenshots/new-issue-light.webp">
</picture>

### A list, in light or dark

The list groups issues by status. Each header stays pinned while you scroll through its section and folds it with
a click. Drag an issue up or down to give it a new place, or into another section to change its status, as on the
board; drop it on the middle of another issue, which lights up, to make it that issue's sub-issue. A row shows an
issue as its card does, its type first among the tags, labels as a dot and a name and the milestone in grey, and it is
the same list wherever issues are listed: in an issue's sub-issues and the issues it blocks or is blocked by too. A
sub-issue is indented as a whole, right of the line from its parent, and an epic's issues hang the same way under its
name. The app follows the system appearance, or stays light or dark if you prefer.

Its icon is one issue card filling the square: a done mark and two lines, white on indigo. Settings (on iPhone and
iPad, your account) offers it in blue, teal, green, orange, pink, graphite or as indigo on white too, and on the Mac in
any colour you pick, which the app draws for the Dock while it runs. Each follows light and dark mode.

<img alt="The list grouped by status, half in the dark appearance and half in the light one" src="Design/screenshots/list-appearance.webp">

### Zoom and plan on a timeline

Pinch on a trackpad or iPad to zoom a timeline, or use its zoom controls. On the Mac, ⌘+ and ⌘− zoom, ⌘0 resets to
Months or Quarters (also available with the Reset Zoom button), and holding ⌘ while scrolling zooms under the
pointer. Zoom has limits at both ends. Bars wide enough to read show their issue's title, with an ellipsis when it
does not fit on one line. On the Mac, a sideways two-finger swipe scrolls through the dates; once the timeline is
scrolled all the way to one side, a new swipe goes back or forward, as on a board.

In a project's roadmap view, drag the middle of an issue's date bar to move it while keeping its duration. Drag the
left or right edge to change only the start or finish date. On iPad, touch and hold the bar before dragging; an
ordinary swipe scrolls through dates. Dates snap to days and the edges stop at each other; Esc cancels on the Mac. A
single date moves as a point. VoiceOver offers the same changes in one-day steps. The project must allow editing, and
the bar must use the issue's own date fields; iteration and milestone dates keep their existing meaning. The change
appears locally and joins the sync queue when you release the bar. Right-click an issue's name or bar for the same menu
as on a card; on iPad, touch and hold its name. Right-click a group's line for the menu of a group in the list: fold it
or all of them, or start a new issue in it.

### Every issue, on a board or not

An issue someone opened straight in a repository isn't lost because nobody put it on a board. **All Issues**, at the
top of the project's views in the sidebar (`G` then `A`), lists the board's issues by status together with every issue
of its repositories that is on no board, like a team's issues in Linear. Those on no board come first, under
**No project**, and the quiet number beside All Issues says how many of them are open: click the circle with the plus
(or press `S`), pick a column, and the issue is on the board. A new issue started there can stay on no board. Where a
project has several repositories, each row names its own. **Board** in the toolbar (`⌘1`) shows All Issues as a board
instead: the issues on no board in a column of their own, then the board's columns. Drag one of them onto a status to
put it on the board there. Move the columns around and hide the ones you don't need; that stays on your device, and the
board on GitHub keeps its own order. My Issues shows everything assigned to you, on a board or not, and in a project
where nobody else has open issues, what is assigned to nobody.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/all-issues-dark.webp">
  <img alt="All Issues of a project, with 4 beside it in the sidebar: five issues under No project at the top, then In Review and In Progress with sub-issues under their parent" src="Design/screenshots/all-issues-light.webp">
</picture>

### My Issues: what you're doing, in every project

My Issues opens as an overview of your work: a card for each project you work in, all the same size, so that a
laptop's screen shows six of them at once. A card pages sideways through the columns of its board that hold issues of
yours, what you have started first. Swipe with two fingers, or click one of the status icons beside the project's
name, under which it says which column you see and how many issues are in it; hover an icon for its column's name.
When a column holds more than a page shows, "39 more in Notebook" leads to the rest on the project. **Pages in Each
Card** in the filter's display picks the columns: what is in progress and to do to start with, and the backlog, cards without a
status and **Done this week** when you ask for them. **Needs you** pages through what wants you now, whatever the
project: overdue, due today, urgent and not started, idle for a week, or on no board. A started issue nobody has
touched for a week says how long it has been idle. In a project where nobody else has open issues, the issues assigned
to nobody count as yours, since on a board of your own you rarely assign them; hidden projects stay out.

The overview arranges itself, what needs you first, then work in progress, then projects with only things to do, until
you move a card. Drag one by its name: it lifts and follows the pointer, a slot shows where it will land and the others
make room, and Esc puts it back. Right-click a card to show its project or take it out; right-click beside the cards
to add it back or let the overview arrange itself again. Your order is kept in iCloud, so your Mac, iPhone and iPad
show the same. Drop an issue on a status icon of its card to move it to that column, and press ← or → to turn the page
of the card the keyboard is in. On iPad the cards stand two or three to a row, on iPhone one under another, each paging
sideways, and **Customize…** in the "…" menu moves, removes and adds them.

**List** in the middle of the toolbar shows everything as one list instead. My Issues has a filter and Display options
of its own, like a view's. Press `F` to keep only one project, what is urgent or what is due this week (in the overview
too), and `⇧V` to order the issues, group the list by status, project, priority or due date, or pick the overview's
pages. Status and priority are
compared by what they mean, so "In Review" in one project and "Doing" in another are both in progress, and "P0" and
"Urgent" are both urgent. A card's pages and the list start with the most urgent issues; grouped by project, the
list's rows leave out the project's name. GitHub has no view behind My Issues, so its filter and Display options stay on your
device.

To see only your own work on the boards too, press ⇧⌘M or turn on **Only My Issues** at the top of the filter, the
symbol at the right of the toolbar: every board, list, milestone and the roadmap then shows only the issues assigned
to you, alone or with others, by the same rule as My Issues, wherever you go, until you turn it off. A **Mine** chip
under the toolbar says so, and its cross shows everyone's issues again. An issue you take yourself off stays where it
is until you leave the page, a new issue starts out assigned to you, and a page with nothing of yours says so. The
views on GitHub stay as they are.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/my-issues-dark.webp">
  <img alt="My Issues' overview: five cards of one size, Needs you with the overdue crash, Git Issues and Website on their In Progress page, Jordan's blog on its Writing page and the two issues on no board, each card with the open column under its name and a status icon for every page beside it" src="Design/screenshots/my-issues-light.webp">
</picture>

### Milestones, epics and a roadmap

Plan a board the way Linear plans releases and projects, with what GitHub has. Its next milestones sit under
Milestones in the sidebar; each shows the board's columns with only its issues, or a list grouped by epic, with how much is done
and the day it is due. `⇧M` puts issues into one, and `⇧C` into an iteration of the board: the current one, the next or
a later one, as GitHub counts them from the dates. An epic is an issue labelled "epic" whose sub-issues are the work:
**Make Epic** in the right-click menu, `M` then `E` to put an issue into one. On the board and in the list, the
issues of an epic in the same column stand together under its name, so you see at a glance what belongs to what;
drag the name and they move together, drop a card among them and it joins the epic. The roadmap lays the epics out over
the milestones their unfinished issues are in, on a timeline: drag a bar onto another milestone and the epic moves
there with everything left to do, drag a milestone's diamond to change its day. When a milestone's day has come,
**Complete** closes it on GitHub and moves what isn't done to the next one.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/roadmap-dark.webp">
  <img alt="The roadmap of a board: five epics, four of them as bars on a timeline over the milestones 0.3, 0.4 and 1.0 with how many of their issues are done, and one under Later" src="Design/screenshots/roadmap-light.webp">
</picture>

### A project's views, in the sidebar

The sidebar is about one project at a time, as Linear's is about one workspace. The Inbox and My Issues come first, as
they cover every project; under a line follows the project, with an icon you pick, its repositories under its name and
a menu that switches to another, and under it are All Issues and the project's views as GitHub has them, such as "This week" or open bugs by area, then its milestones. A view
shows what its filter finds, as a board or as a list grouped the way GitHub groups it. The filter is a row of chips
over the issues, as in Linear: press `F` to add one for a status, a person, a label, a milestone, an iteration or any field
of the project, click a chip to change it. A changed filter stays yours until you press `⌘S`, which saves it to the
view for everyone. The filter symbol at the right of the toolbar has all of it in one panel: Only My Issues, the
view's filter, and below it how the view shows (`⇧V`): by other columns or groups, in another order, or with the
iteration on its cards, with one **Save for Everyone** for both. Board and List are in the middle of the toolbar.
New views, renamed ones and deleted ones are GitHub's too, so a view looks the same on github.com.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/views-dark.webp">
  <img alt="The sidebar with the project Git Issues at its top and its views Board, This Week, By Area, Bugs and Sync, Release Plan, Epics and Team under it; This Week open as a board, its filter Iteration is Current as a chip, and over the columns Cycle 4 with its dates, the days left, its progress and arrows to Cycle 3 and Cycle 5" src="Design/screenshots/views-light.webp">
</picture>

What a view is for decides how it looks, read from how it is set up on GitHub. Grouped by parent issue, milestone or
iteration, its groups show how far each is, and those with nothing under way start folded: a view of work packages
opens as an overview. Grouped by assignee, each person's bar is what they have open. A view of one iteration shows
that cycle on top, with the days left and arrows to the one before and after. A roadmap view is a timeline of the
issues' start and target dates, their iterations or their milestones.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/timeline-dark.webp">
  <img alt="The view Release Plan as a timeline: its issues grouped by milestone, 0.3 with 4 of 15 done and a bar of its progress, each issue a bar across its cycle in the colour of its status, today as a line and the days of 0.3, 0.4 and 1.0 as diamonds over the months" src="Design/screenshots/timeline-light.webp">
</picture>

## iPhone and iPad

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/devices-dark.webp">
  <img alt="Issues on iPad with the board and the sidebar, and on iPhone with the board, one column at a time" src="Design/screenshots/devices-light.webp">
</picture>

The iPhone and iPad app is the same app as the Mac's, built from the same project: sync, offline queue, conflict
handling and every action are shared code, and so are the colours, status circles, priority bars, labels and avatars.
The interface uses the system's own parts.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="Design/screenshots/iphone-dark.webp">
  <img alt="Three iPhones: an issue with its properties as chips, the menu on a long press, and a new issue being typed" src="Design/screenshots/iphone-light.webp">
</picture>

- **iPhone:** no tab bar: the app opens where you left it, usually a project's board. ‹ leads to the project's page
  (All Issues with how many of its issues are on no board, its views with how many of their issues are open, its next
  milestones with when they are due, and the roadmap), as Mail has its mailboxes under the Inbox, and ‹ again to Home,
  which has the Inbox and My Issues as two tiles with their counts, as Reminders has Today and Scheduled, what you
  pinned from the projects' pages as more tiles, and every project under them. Touch and hold a project there, or swipe
  it left, to hide it: hidden ones wait folded at the end of the list, as on the Mac. A project opens on the view you
  used last, which names the screen with the project under it. Search and New Issue are at the foot of each screen, as
  in Notes. A project's board shows one column at a
  time, with every column and its count in a strip over it: swipe, or tap the strip, to turn to another column. Touch and hold a card and drop it on a column in the strip to move it
  there, first in that column; held over a column a moment, the board turns to it, to place the card among its cards.
  Held a moment over the middle of another card, that card lights up, and the card you let go there becomes its sub-issue.
  Lists for the views that are lists, and each project's All Issues, grouped by status, with sections that fold and
  headers that stay pinned (All Issues turns into a board with **Board** in its "…" menu, its issues on no board a
  column of their own); My Issues shows its cards, one under another on iPhone and two or three to a row on iPad,
  each paging sideways through its project's columns, and Needs you. Swipe right to mark an issue done, swipe left to assign it to yourself or delete it, touch and hold for the same menu as the Mac's right-click,
  and drag after holding to give an issue a new place in its section.
  Sub-issues with their parent's status hang under it, as on the Mac, and the arrow beside the parent folds them; those
  with another status stand under a quiet header of their parent, a single one too, which folds two or more when you
  tap it and opens the parent over one, and whose menu opens the parent and changes its status; a card whose
  sub-issues aren't under it stands on a small pile of cards.
  A milestone is a list grouped by epic,
  the roadmap a list of epics by milestone. The open view's filter is a line over its list or board; tap it to change
  the filter, and Display in the filter menu (the filter symbol in the bar) turns a view into a list or back. Touch and hold a view on the
  project's page for its menu. A view's groups show their progress or each person's load, and a view of one iteration has the cycle on top, as on the Mac. My Issues'
  "…" menu shows it as the overview or a list, picks the overview's pages, filters it, groups the list by status,
  project, priority or due date and orders it; its filter shows as a line under the title.
  In the Inbox, swipe right to read and left to snooze or archive. In an issue, the title and description are edited in
  place, the Markdown drawn as on GitHub while you write, with a bar above the keyboard as in Notes (its Aa opens the
  Format panel); on its left, buttons come in for what the caret is in: its style, which a tap takes off, the line's
  checkbox, moving a list item in or out, and opening a link. On the touch keyboard the stars of bold and the other
  styles' marks stay hidden, as in Notes: a tap at the end of bold text types on in bold, and Delete takes the letter
  you see. A link to another issue the app has opens that issue. The properties are glass chips under the title, the
  sub-issues rows as in the lists (by priority, or another order from the "…" beside its plus; the arrow beside one with
  sub-issues of its own unfolds them under it; touch and hold one and drop it onto another to put it under that one),
  the comments a conversation, and the comment field stays at the bottom
  as in Messages, showing `⌘↵` beside its button while you write with a keyboard attached. **Select** in that "…" puts circles in place of the sub-issues' status, as in Mail: tap several,
  unfolded ones too, then move them all under another parent with the bar at the bottom, or change their status,
  priority, assignee or labels from its "…" or a picked one's menu. A project's board on iPad stands its cards on
  grey without borders or lanes, as on the Mac; a column's "…" hides it on that iPad, and the hidden ones wait at the end of the
  board and under Display in the filter menu, a tap away from coming back.
- **iPad:** a sidebar with the Inbox, My Issues and Search, then every project, each a tap
  away (touch and hold one, or swipe it, to hide it; the hidden ones wait folded at the end of the projects),
  and under them the entries of the project open: All Issues and its views, and its next milestones and roadmap; your
  account is at its foot. A view opens as a board, a list or, for a roadmap view, a timeline; cards are moved with drag and
  drop (touch and hold, then drag), and one dropped onto the middle of another card becomes its sub-issue. A milestone opens as the board's columns or a list, the roadmap as the timeline,
  whose bars move with a finger. An issue shows its properties in a column
  beside it, and the Inbox shows the selected issue beside its list, as in Mail. With a keyboard, the Mac's shortcuts
  work: J and K, S P A L I, ⌘1 ⌘2 ⌘3 ⌘4, ⌘K, ⌘N, ⌘R, ⌘[, ⌘↵, ⌘Z and ⇧⌘Z, ⇧⌘M, and in the Inbox ← →, U, E, H and ⇧S. S, P, A and L open
  their picker ready to type in; Return picks the first match. While writing, the Mac's Format shortcuts work too
  (⌘B, ⌘I, ⇧⌘H, ⇧⌘L and the others), listed while you hold ⌘, the Markdown shows next to the caret as on the Mac, and
  Tab and the arrow keys go between an issue's title and its description. With a pointer, ⌘-click and Shift-click pick several
  sub-issues in an issue, as on the Mac; the keys then change all of them, and Esc lets them go.
- **Sample data:** "Explore with Sample Data" on the sign-in screen shows two sample projects without a GitHub account.
  Nothing there is sent anywhere.
- **In the background:** changes made just before locking the phone are still sent, and iOS refreshes the app now and
  then so it opens up to date, the Inbox included. Reminders of due issues are notifications the phone schedules
  itself, so they come on time. There are no other push notifications: GitHub can't push to an app without a server
  of its own, which Issues deliberately doesn't have.

## What it does

- **Board and list** for every GitHub Project you can see, plus **My Issues**: everything assigned to you, as an
  overview of cards you arrange (a card per project that pages through its columns, and what needs you now), or as one
  list with its own filter, grouped by status, project, priority or due date.
- **Only My Issues.** One switch in the filter, or ⇧⌘M, narrows every board, list, milestone and the roadmap to the
  issues assigned to you, wherever you go, and leaves the views on GitHub alone.
- **All Issues** of a project: its board's issues and those of its repositories on no board, which one click puts on
  the board. As a list, or as a board with a column of its own for the issues on no board and its columns in your own
  order.
- **Sub-issues and blockers.** Put any issue under another one, also by dropping it onto that issue on the Mac, add
  issues that exist already as sub-issues, and mark which issues block which; a blocked issue carries a red flag that
  names what blocks it, on its card and in its parent's sub-issues. Sub-issues with their parent's status hang under it
  on the board and in the list, those with another status stand under a quiet header of the parent, and
  a parent is done when its last sub-issue is. An issue lists its sub-issues by
  priority, or by status, newest first or in GitHub's order, and unfolds sub-issues of sub-issues as a tree.
- **Issue types.** Bug, Feature, Task and the types your organisation adds, in their GitHub colours on cards, rows and
  the issue's page. Change them from the same pickers and menus as every other property, and filter or group a view by
  them.
- **Milestones, epics and a roadmap.** A board's milestones with their own board and progress, epics whose
  sub-issues are the work, and a roadmap of the epics over the milestones, on a timeline or as a list. Completing a
  milestone closes it on GitHub and moves what is left to the next one. Issues go into the board's iterations too: the
  current one, the next or a later one.
- **A project's views** in the sidebar, one project at a time, with a filter of chips like Linear's that is GitHub's
  own filter underneath. Change it for yourself, save it for everyone, or make, rename and delete views; GitHub shows
  the same. Each view shows what it is for: work packages with their progress, a team with each person's load, a cycle
  with its days left, a roadmap as a timeline.
- **An Inbox** with GitHub's notifications about issues and pull requests: who did what, the issue beside it, and
  read, archive, snooze and unsubscribe in one key. Read and archived are the same on github.com. Issues your own
  account assigned you to with `gh` or a coding agent show up too, which GitHub doesn't notify you of. It sorts them
  into Needs You, From You, Updates and All, and only Needs You counts.
- **Instant.** Every change is written to a local database first and shows in the same frame. GitHub is updated in
  the background.
- **Works offline.** Changes queue up and are sent when the connection returns.
- **Careful with other people's work.** Changes are sent field by field, descriptions edited in two places are
  merged, and when a merge isn't possible nothing is overwritten: you choose.
- **Status columns are yours to shape.** Add, rename, recolour and remove columns from the board, and drag a column
  by its header to move it; they are the project's Status field on GitHub. Give a status its icon: Backlog, Todo, In
  progress, Done or Canceled, which also says whether an issue in it is closed. A status added, renamed or removed on
  github.com shows as soon as you pick a status. Hide a column you don't need to see, such
  as Done, on your device alone. In the list, drag a section by its header to arrange the list your way (that order is
  a preference on your Mac and leaves GitHub alone).
- **GitHub's Markdown, always drawn.** Headings, lists, checklists that tick, alerts, code in colour, tables, Mermaid
  diagrams and maths, drawn natively in the app's type and colours while you write them, and typed as in a notes app:
  the Markdown shows only next to the caret, and on the touch keyboard not even there. In descriptions, comments, the
  comment field, new issues and milestones.
- **Keyboard first.** Single keys change status, priority, assignee, labels and the due date, and pickers offer your
  last choices first, so a run of similar changes takes one key each. Back and forward work like a browser: ⌘[ and ⌘],
  the side buttons of a mouse, or a two-finger swipe. On a wide board or a timeline a swipe scrolls instead, until it
  is scrolled all the way to that side.
- **Undo and redo.** ⌘Z takes back the last change and ⇧⌘Z brings it back, step by step, and the Edit menu
  says which: an issue's status, priority, dates and fields, its place on the board, title and description, assignees,
  labels, type, parent, blockers, milestone and epic, also for several picked issues at once; a milestone's details, a
  board's columns, a view's name, a hidden project, and reading, snoozing or archiving in the Inbox. What undoing does
  goes to GitHub like any other change, offline too. New issues, comments and deleted issues stay as they are, since
  taking them back would mean deleting something on GitHub for good or can't be done there at all, and so does an issue
  put on a board.
- **Due dates and reminders.** The day an issue is due, typed in a few words or picked in a month, and a notification
  on that day for issues assigned to you, from each of your devices.
- **In nine languages.** English, German, French, Spanish, Portuguese (Brazil), Russian, Japanese, Korean and Chinese
  (Simplified), following your device's language. Column and priority names are understood in each of them (an
  "Erledigt" column closes issues as "Done" does), and so are due dates typed in them ("morgen", "来週の金曜").
- **Native.** Swift and SwiftUI, with AppKit where it matters for smoothness. Apple silicon only. The window has a
  sidebar, a toolbar and an inspector as Mail and Notes do, in Liquid Glass; the right-click menus are glass too, but
  as big as the pickers and with a search field.
- **On iPhone and iPad too.** One app for all three: the same sync, offline queue and actions, with an interface
  built from the system's own parts (see above).

## How it maps to GitHub

Nothing is invented on top of GitHub. Each concept is the GitHub feature it looks like:

| In the app | On GitHub |
|---|---|
| Board | A GitHub Project |
| Columns | The project's **Status** field |
| Moving a card to a "done" or "cancelled" column | Status changes, and the issue is closed as *completed* or *not planned* |
| Priority | A single-select project field named **Priority** (the app can add it for you) |
| Due date | A date field of the project named **Due date**, *Due*, *Deadline* or *Target date* (the app adds one the first time you set a date) |
| Reminders | Notifications each of your devices schedules itself from the due dates; nothing on GitHub |
| Card order | The item's position in the project |
| All Issues | The project's items, and the issues of its repositories (those linked to the project, and those its issues come from) that are in no project |
| No project | An issue that is in none of your projects; adding it to one is GitHub's *Add to project* |
| Sub-issues, labels, assignees, comments | The native GitHub features |
| A label typed into the picker | A new label in the issue's repository, in one of GitHub's colours |
| A status typed into the picker | A new option of the project's Status field, beside the statuses of its kind and in their colour; every other status keeps its id, so no card loses its status |
| A status's icon (Backlog, Todo, In progress, Done, Canceled) | Nothing on GitHub, which has no icons for statuses: guessed from the status's name ("Erledigt" is Done), or the one you pick, kept in iCloud for you alone. Done and Canceled close an issue moved there |
| Sub-issues hanging under their parent | Only how the app arranges them; GitHub's order and fields stay as they are |
| The order of an issue's sub-issues | Only how the app lists them, kept on each device; GitHub's order stays as it is |
| A parent done with its last sub-issue | The parent's status moves to the done column and it is closed, as if you had moved it there |
| Blocked by and blocking | GitHub's issue dependencies |
| Issue type | GitHub's issue types, with their colours; the choices are those of the issue's repository |
| Milestone | GitHub's milestones of the board's repositories; those of the same name are one, and a repository gets a copy when an issue of it goes in |
| Completing a milestone | Closing it on GitHub; its unfinished issues get the next milestone if you choose |
| Epic | An issue with the label *epic* (made in the repository the first time) or the issue type *Epic* |
| An epic's issues | Its sub-issues |
| Roadmap | Only how the app lays out the epics over the milestones; the stretches end on the milestones' due dates |
| A project's views in the sidebar | The project's views, in GitHub's order; board views as a board, table views as a list, roadmap views as a timeline |
| A view's filter chips | The view's filter, in GitHub's own words (`label:bug,sync is:open`, `iteration:@current`) |
| A changed filter, before Save | Kept on your device, as GitHub keeps unsaved changes in your browser |
| Board or list and the fields shown | The view's layout and visible fields, saved with **Save for Everyone** |
| Other columns, groups or order | Yours alone: GitHub sets a view's columns, grouping and sorting only when it is made |
| A hidden column | Yours alone, on each device: the column and its issues stay on GitHub for everyone |
| All Issues as a board, the order of its columns | Yours alone, on each device: the board's statuses on GitHub keep their order |
| My Issues' overview or list, filter, groups, order, and the page each card shows | Yours alone, on each device: GitHub has no view of everything assigned to you |
| The order of My Issues' cards, and those taken out | Yours alone, the same on your Mac, iPhone and iPad through iCloud |
| Iteration on a card or row | The project's Iteration field, or any single-select field the view shows |
| An issue's iteration, Current and Next | The project's Iteration field, by the name the project gives it (such as Sprint); which iteration is current and which is next GitHub works out from its dates, as for `@current` and `@next` |
| A group's progress ("4/6") | The view's issues in it that are done, of all; a view grouped by parent issue, milestone or iteration |
| A person's load | Their open issues in the view, the ones with a started status in yellow; a view grouped by assignee |
| The cycle over a view and its arrows | The iteration the view's filter names (`@current`, `@next`, `@current+2` or its title); an arrow changes the filter, in the same kind of words, until **Save** |
| Bars on a roadmap view's timeline | Date fields named like a start and an end (Start date, Target date), else the iteration, else the milestone's day; GitHub doesn't say which fields its roadmap uses |
| Dragging an issue's date bar or its edges | Changes its project date fields through the offline sync queue: both dates when moving, one date when resizing |
| A project's icon | Nothing on GitHub, which has no icons for projects: the glyph and colour you pick are kept in iCloud, for you alone |
| Inbox | Your GitHub notifications about issues and pull requests; read and archived (GitHub's *Done*) are the same there. Due issues, and assignments your own account made outside the app (found in the issues' timelines), are the app's own entries, read and archived in iCloud |

Boards show the issues in their project; All Issues adds the open issues of its repositories that are on no board
and those of them closed in the last four weeks. My Issues shows the open issues assigned to you anywhere on GitHub,
and those assigned to nobody in projects where nobody else has open issues. The Inbox also shows
issues and pull requests from other repositories that GitHub tells you about, and can put them on a board. What a
column means (backlog, in progress, done, cancelled) is inferred from its name, since GitHub stores only the label.

## Offline and conflicts

GitHub cannot push changes to a desktop app, so the app asks for changes every 15 seconds while it is in front, and
immediately when you return to it. Other people's changes therefore appear with a short delay. A board on GitHub
doesn't record every change to its issues (a new parent, sub-issue or blocker never, an edit not always), so the app
also reads each repository's issue events; when nothing happened, GitHub says so without counting it against its
rate limit. The Inbox asks for new notifications at the pace GitHub sets, about once a minute, which is just as free
when nothing changed. As often, it searches for issues assigned to you that changed in the last few minutes, to find
the assignments your own account made, which GitHub sends no notification for.

Right after signing in, the board on screen comes first and your other projects follow right after each other. Until
the last one is in, the line under the title reads "Loading issues from 3 projects…", and My Issues shows a spinner
while none of your issues have come in yet.

You are at the foot of the sidebar: your picture, your name, and a line on how syncing is going ("Synced just now",
"Offline · 3 queued"). The dot on your picture says the same in colour: green when everything is on GitHub, the
accent colour while your changes go out, an amber ring when you're offline, and amber when something needs you. When
you're offline, a change needs your decision or syncing fails, a card above you says so and offers the next step (show
the waiting changes, open the issue, try again). The rest of the time there is nothing more at the foot.

When you and someone else change the same issue:

1. **Different fields:** both changes stick. You set the priority, they move the card; nobody loses anything.
2. **The same field:** yours is applied when you reconnect, and a notice offers to switch to theirs.
3. **The same description or title:** edits to different lines are merged. If they overlap, your version is kept on
   screen but not sent until you pick "Keep mine" or "Use the GitHub version".
4. **The issue was deleted or removed from the project:** your queued changes are dropped and you are told.

## Getting started

Issues is [in the App Store](https://apps.apple.com/app/id6819589759) for the Mac, iPhone and iPad, free. To build it
yourself instead:

### Requirements

- A Mac with Apple silicon running macOS 27 or later
- Xcode 27 or later
- A GitHub account with at least one [Project](https://docs.github.com/issues/planning-and-tracking-with-projects)

### Build and run

```bash
git clone https://github.com/lukaskaibel/issues-for-github.git
cd issues-for-github
open GitIssues.xcodeproj
```

Choose **My Mac**, an iPhone or iPad simulator, or your own device as the destination and press **Run** (⌘R) in Xcode.
Dependencies are fetched automatically on the first build. Running on your own iPhone or iPad needs your team in
`Config/Local.xcconfig`; the simulator doesn't.

To use the app day to day without Xcode, build an optimised copy instead. The script quits a running copy and opens
the new one, so you can run it again after pulling changes:

```bash
Tools/run-release.sh
```

Without any setup the app is signed to run on your Mac only, which is all a local build needs. To sign with your own
Apple Developer team, copy `Config/Local.xcconfig.example` to `Config/Local.xcconfig` and fill in your team ID.

### Signing in

The sign-in screen offers up to three ways to sign in, depending on your setup, and sample data:

| Option | When to use it |
|---|---|
| **Use my GitHub CLI login** | You have [`gh`](https://cli.github.com) installed and signed in. Nothing to configure. If projects don't load, run `gh auth refresh -s project,read:org`. Not in the App Store build. |
| **Personal access token** | Create a classic token with the `repo`, `project` and `read:org` scopes. It is stored in your Mac's keychain. Fine-grained tokens can't read notifications, so the Inbox stays empty with one. |
| **Sign in with GitHub** | Shown when the build has an OAuth client ID. Register a GitHub OAuth app with the device flow enabled and set its client ID as `GITHUB_CLIENT_ID` in `Config/Local.xcconfig`. |
| **Explore with Sample Data** | Two sample projects to try everything without a GitHub account. Nothing there is sent anywhere; leave them from the account menu. |

On iPhone and iPad there is no GitHub CLI; sign in with GitHub or a token there, or let the Mac's login carry over:

- **The login is shared through iCloud Keychain.** Signed in on the Mac, the iPhone and iPad sign in by themselves (and
  the other way round). The Mac needs a build signed with your team for that: set `GI_MAC_ENTITLEMENTS` in
  `Config/Local.xcconfig` (see the example file). Signed in with the GitHub CLI, the Mac asks once whether to share it.
- **Sign Out** signs out of one device. **Sign Out Everywhere** removes the login from iCloud Keychain, which signs
  out all of them.

Your token never leaves your devices except to talk to `api.github.com`. There is no server and no analytics.

## Using it

Hover an issue or move to it with the arrow keys, then:

| Key | Action |
|---|---|
| `⌘K` or `/` | Command palette: run a command or jump to an issue |
| `C` or `⌘N` | New issue |
| `S` `P` `A` `L` | Change status, priority, assignee, labels; `S` puts an issue on no board onto one |
| `T` | Set the issue's type, such as Bug or Feature, or take it away (`0`) |
| `I` | Assign to me, or unassign |
| `D` | Set the due date: type "fri", "next week", "in 3 days" or "12.10.", or pick a day |
| `M` then `P` / `B` / `X` | Set the parent issue, mark as blocked by another issue, mark as blocking one |
| `⇧M` | Put the issue into a milestone, or take it out of one |
| `⇧C` | Put the issue into an iteration of its board, marked Current and Next, or take it out of one (`0`) |
| `M` then `E` | Put the issue into an epic |
| `↑` `↓` or `J` `K` | Move through issues; `←` `→` change column on the board |
| `⌥↑` `⌥↓` or `⌥K` `⌥J` | Move the issue up or down its column or list section |
| `Return` | Open the issue; `Esc` goes back, to the parent if you came from it |
| `Space` | Peek at the issue in a panel over the board or list; `J` `K` move the peek along. On a Force Touch trackpad, a deep press on the issue does the same |
| `X` | Pick the issue for a change to several at once; `⇧↑` `⇧↓` or `⇧J` `⇧K` pick a run, `⌘A` picks all. With the pointer, ⌘-click picks one and ⌘-drag every issue it passes over |
| `⌘[` `⌘]` | Back and forward (also mouse side buttons and two-finger swipe) |
| `⌘+` `⌘−` / `⌘0` | Zoom a timeline in or out / reset to Months or Quarters; pinch, zoom buttons and ⌘-scroll work too |
| `⌃⌘I` | Show or hide the details of the open issue, in the inspector beside it |
| `⌘⇧M` | Only My Issues: every board, list, milestone and the roadmap shows only the issues assigned to you, until you press it again (also the switch at the top of the filter, the **Mine** chip's cross, and View › Only My Issues) |
| `F` | Filter the view on screen, or My Issues: pick what to filter by, then the values |
| `⇧V` | The filter at how the page shows: the view's columns, groups, order, the fields shown and the hidden columns; My Issues' order, the list's groups and the overview's pages |
| `⌘S` | Save the view's changed filter to GitHub, for everyone |
| `⌃Tab` `⌃⇧Tab` | Next or previous view of the project |
| `G` then `B` / `L` / `M` / `A` / `I` / `P` / `R` | Go to board, list, My Issues, All Issues, the Inbox, switch project, or the roadmap |
| `⌘1` `⌘2` `⌘3` `⌘4` | Board, list, My Issues, roadmap (on the roadmap `⌘1` and `⌘2` switch timeline and list, in My Issues overview and list, in All Issues its board and list) |
| `←` `→` in My Issues' overview | Turn the page of the card the keyboard is in |
| `⌘↵` | Save a description, send a comment, create the issue |
| `⌘⇧C` / `⌘⇧O` | Copy the issue's GitHub link / open it on GitHub |
| `⌘⇧.` | Copy a branch name for the issue, as GitHub suggests it |
| `⌘Z` / `⌘⇧Z` | Undo / redo the last change, as named in the Edit menu; while you type, the typing |
| `⌘⌫` | Delete the issue (asks first; needs admin rights in the repository) |
| `⌘R` | Sync with GitHub now |
| `⌘,` | Settings: light, dark or system appearance, the app icon, the Inbox's categories, and reminders of due issues |

In the Inbox:

| Key | Action |
|---|---|
| `J` `K` or `↑` `↓` | Next or previous notification; its issue opens beside the list and counts as read |
| `←` `→` | The category to the left or right: Needs You, From You, Updates, All |
| `Return` | Open the issue full size; `Esc` goes back to the Inbox. On a row of several issues assigned together, show them one by one |
| `U` / `⌥U` | Mark read or unread / mark everything read |
| `E` or `⌫` | Archive (GitHub's *Done*); `⌘Z` or the message at the bottom undoes it for a few seconds, until it has gone to GitHub |
| `⇧⌫` | Archive everything read |
| `H` | Snooze until later today, tomorrow, next week or a date |
| `⇧S` | Unsubscribe: GitHub tells you about it again only if you're mentioned or comment |
| `S` `P` `A` `L` `I` | Change the issue, as anywhere else |

`X` or `⌘`-click picks a notification, `⇧J` `⇧K`, Shift-click or a ⌘-drag over them a run of them, to read, snooze or
archive together;
`S` `P` `A` `L` `I` then change all of their issues, and `Esc` lets them go. Right-click one for everything at once.

Click an issue's priority, status, type, labels, assignees, due date or sub-issue count to change it in place, or right-click
it for everything at once. The right-click menu takes the keys at once: type to find an entry, also one inside a
submenu, `↑` `↓` to move, `→` to open a submenu or picker, `Return` to pick and `Esc` to close. A pick closes the
dropdown, and so does a second click on what opened it; for several assignees or labels, tick the checkbox at the start
of each row, or hold Shift while you click or press Return. The pickers for parent, epic, blockers, labels and assignees
list up to three recent choices at the very top, above a line (also above **Remove from #…**), with the light on the
likeliest, so `Return` repeats it: the latest, or one chosen twice in a row before a single other pick. Adding an
existing sub-issue offers the issues you made in the last day first. The sub-issue
count lists the sub-issues, whose status, priority and assignee change right there too. The red flag of a blocked issue
names the issue that blocks it, `#5`, with `+1` for each further one, and lists them all when clicked, also beside a
sub-issue in its parent. In the list, click a section header to fold it; Option-click folds them all.

Sub-issues with the same status as their parent hang under it, indented; click the arrow beside the parent, or
right-click it, to fold them in or out. Folded in, or with another status, they show as cards under the parent's card,
one for each up to three. A sub-issue whose parent has another status names its parent instead, and a click there
changes the parent. When you finish the last open sub-issue, the parent moves to Done too; Settings ›
Sub-issues turns that off.

In an issue, a sub-issue that has sub-issues of its own shows how many of them are done; click the arrow beside its
status to unfold them under it, and theirs under them. They stay unfolded on this Mac until you fold them again.

In an issue, the plus beside the sub-issues adds one: type to find an issue by title or number, or pick
**New sub-issue…** to create one with what you typed. The arrows beside the plus order the sub-issues, in every issue:
by **Priority** (the most urgent first, those without one after them), **Status** (work in progress first),
**Newest First** or **GitHub's Order**. In all but GitHub's order the done ones go last. They start out by priority,
and the list a card's sub-issue count opens follows the same order. Right-click an issue for **Set Parent Issue…**, **Add
Sub-issue** and **Mark As** (blocked by, blocking). These pickers find issues the same way; picking a checked one takes
it away again. The issue's inspector has Parent, Blocked by and Blocking rows that open the same pickers, and the ✕ that
shows when you point at a blocker in the issue takes it away. ⌘-click or Shift-click sub-issues in an issue, or hold ⌘
and drag over them, to pick several; right-click one of them to move them all under another parent, into an epic or out of their parent, or to
change their status, priority, assignee or labels together. `Esc` lets them go.

A project's next two milestones and its roadmap are listed under Milestones in the sidebar. In a milestone, click its date to change it, the text under the header to edit its name and description,
and **Complete** (or the "…" menu) to close it: what isn't done moves to the next milestone or stays, as you choose.
In its list, drag an issue into an epic's group to make it a sub-issue of that epic. On a board and in its list, the
issues of an epic in the same column stand together under the epic's name, a single one too; click it to open the
epic, or its arrow to fold two or more away. Drag the name to another column, or another place in its column, and all of them go along,
with a message that undoes it; its right-click menu moves them to another status too. Drop an issue among them to put
it into the epic. On the roadmap's timeline, drag
an epic's bar onto another milestone, or down to Later, and its unfinished issues go with it; drag a milestone's
diamond sideways to change its day; Months and Quarters set how much time fits. In the roadmap's list, drag an epic
into another milestone's group. An epic's page shows its sub-issues by milestone, with a plus for a new one in each.

Click the project's name in the sidebar to switch to another; its All Issues, views and milestones follow.
**Go to View…** in the command palette opens any view of any project. Click a filter chip's property, comparison or
values to change them, and its cross to remove it; **Edit Filter as Text…** at the end of the filter menu takes
GitHub's own filter words. A dot beside a view means its filter is changed here and not saved; **Reset** takes it
back. My Issues' chips work the same and need no saving; with two or more, **Clear Filter** beside them takes all of
them away. Double-click a view in the sidebar to rename it, and right-click it to duplicate it, delete it or open it on
GitHub. **New View** under the views makes a new one, starting from the one open: name it, pick board or list, and its columns or groups and order, which GitHub keeps from then on. A
new issue made in a view gets what the view's filter asks for, such as this iteration or a label.

A view of one iteration has the cycle over its issues; the arrows beside it show the one before or after, a changed
filter until you save it. On a roadmap view's timeline, click a group to fold it and an issue's name to open it;
**Display** in the filter switches between timeline, board and list.

A description is drawn as on GitHub and edited right there. Click a checkbox to tick it, a link to open it (one to
another issue the app has opens that issue here, in comments too), and anywhere else to type: the Markdown of what the
caret is in shows faintly beside it. Click into a table, a diagram or a
formula to edit its source, with the diagram or formula drawn under it as you type; when the caret leaves, it is drawn
again. The pencil after a link changes its address, and the button in the corner of a code block copies the code.
`Esc` or `⌘↵` leaves the description, which saves it; it is also saved a moment after you stop typing.

While writing a description, a comment or a new issue (also on iPad with a keyboard):

| Key | Action |
| --- | --- |
| `⌘B` `⌘I` `⇧⌘X` `⌘E` | Bold, italics, strikethrough, code: on, or off inside it. At the end of a style it leaves it, just behind it goes back in; at a caret in a word, the word |
| `⌘L` | Link: the selected text, or a new one, and its address in a popover |
| `⇧⌘T` `⇧⌘H` `⇧⌘J` `⇧⌘B` | Title, heading, subheading, body |
| `⇧⌘L` `⇧⌘7` `⇧⌘9` `⌘'` | Checklist, bulleted list, numbered list, quote |
| `⇧⌘U` | Tick or untick the checkbox |
| `Return` | Continues a list or quote; on an empty item ends it. At the end of bold text, leaves it for the next line. On a heading without text, takes the heading off; at the start of a heading, puts a line above it |
| `Tab` `⇧Tab`, or `⌥⌘]` `⌥⌘[` | Nest or un-nest a list item; in code, indent |
| `-` at the start of a line | A bullet, with its space; `- []` makes a checkbox |
| `**` `~~` | Bold or strikethrough with its closing pair, the caret between; the closing marks you type are stepped over, and a space right after leaves plain stars |
| `##` at the start of a line | A heading, with its space: `##Plan` becomes the heading Plan, and so does `##` typed in front of a line; one `#` stays as it is |
| `Tab` `↓` `→` in the title, `↑` `←` `Delete` at the start of the description | Into the description, at its start (`↓` from the title's last line, `→` from its end), and back to the end of the title |
| `Delete` | Behind a style, deletes its letters and keeps its marks until the last one; into a mark, takes the style off; into a list marker, the marker |
| `*` `_` `` ` `` `~` with text selected | Put that mark around the selected words, line by line |

On the board, drag cards between and within columns; press `Esc` mid-drag to put a card back. A parent takes the
sub-issues hanging under it along within its column, and other cards land before or after them, never in between. In the list, drag a
row up or down within its section, or into another section to change its status; My Issues mixes projects, so its
rows aren't moved there: `⇧V` sets their order. Drop an issue on the middle of another one, in a list, on a board,
on an epic's name on a board, or on an issue in My Issues, and it becomes that issue's sub-issue; the issue lights up
while you hold it there, and near its top or bottom edge the dragged issue goes in front of or after it instead.
Picked issues go under it together. The dropped issues keep their status, and a message takes it back with **Undo**.
Only what GitHub takes lights up: not the issue itself or one of its own sub-issues, not pull requests or drafts, not
on a board you can only read, and not past 100 sub-issues under one issue or eight levels. Drag a column by its
header to reorder it, double-click its name to rename it, right-click it for its menu (rename, icon, colour, hide, delete),
and use **Add column** at the right end of the board. **Hide Column** takes a column and its cards off the board on
this device only, for the view you're in; the project on GitHub doesn't change, and the list still shows every status.
Hidden columns are listed at the right end of the board, with how many issues each holds, and under **Hidden
Columns** in the filter's display (`⇧V`); a click shows one again, and **Reset** there brings them all back. All Issues as a board
moves and hides its columns the same way, all of them on this device only: GitHub's statuses keep their order, and
they are renamed, coloured and deleted on the board. Its **No project** column takes no cards; drag one of its issues
onto a status to put it on the board. All Issues' list takes drags the same way.

To change several issues at once, pick them with `X`, the checkbox at the start of a list row, ⌘-click or
Shift-click, or hold ⌘ and drag over them: every issue between where you pressed and the pointer is picked, and
dragging back lets go of the ones it leaves. On a board the drag reaches across columns, and a list or column scrolls
while you hold the pointer at its edge. Started on a picked issue, the drag lets them go instead, and `Esc` before you
let go of the button puts the picks back as they were. A bar at the bottom then sets status, priority, assignee, type, labels or the due date for all of them, and so
do the usual keys, dropdowns and right-click menu. Drag one of them and they all go: on the board and in the list they
lift off together and land one after the other where you drop them. `Esc` or a click beside the issues clears the
pick, and a plain click on an issue opens it and lets the picked ones go. Sub-issues hanging under
their parent are picked the same way, and so are the sub-issues listed in an open issue.

Click or right-click the project's name in the sidebar and choose **Change Icon…** to give it one of 257 glyphs in one of
GitHub's eight colours; until then it is GitHub's table in grey. The glyphs come in groups such as Work, Code,
Devices, Travel, Nature and Sports and Leisure, and typing finds them by name, in your language or in English, or by
group ("sport"). A colour keeps the picker open, a glyph closes it, and the arrow keys and Return work while you type.
**Change Project Icon…** in the command palette opens it as well. GitHub has no icons for projects, so the icon is kept in iCloud: your Mac, iPhone and iPad show the
same one, and nobody else sees it.

The same menu hides the project; hidden projects wait under "hidden" in it. Click yourself at the foot of the sidebar
for your account: who is signed in, Sync Now, changes still waiting to be sent, appearance, settings and signing out.
Both menus work with the arrow keys like any menu.

The app follows the language of your Mac. To use another of its languages for Issues alone, add it under System
Settings › General › Language & Region › Applications; on iPhone and iPad it is Settings › Apps › Issues › Language.

## Using it on iPhone and iPad

| Gesture | Action |
|---|---|
| Tap a section header | Fold it in or out |
| Tap the arrow beside an issue | Fold the sub-issues hanging under it in or out |
| Tap an issue's status circle | Pick its status, in every list, in search and among an issue's sub-issues |
| Tap an epic's name over its issues | Open the epic; the arrow at the end folds two or more in or out |
| Touch and hold an epic's name over its issues | Open the epic, move all of them to another status, fold them |
| Tap a parent's grey name over its sub-issues | Fold two or more in or out; over a single one, open the parent |
| Touch and hold a parent's grey name | Open the parent, change its status, move its sub-issues to another status |
| Touch and hold an epic's name, then drag | Move all of its issues there to another column (iPad) or another place in their section |
| Swipe right on an issue | Done, or reopen |
| Swipe left on an issue | Assign to me (or unassign), delete |
| Touch and hold an issue | Status, priority, assignee, type, labels, due date, milestone and iteration as submenus (Add to Project for an issue on no board); parent issue, sub-issues, blockers and epic; make it an epic; copy link, share, open on GitHub, delete |
| Touch and hold an issue in a project's list, then drag | Move it to another place in its section |
| Tap a person or label in their sheet | Pick it and close the sheet; the circle at the start of the row picks several. Your recent choices are listed first, as in every sheet that picks a parent, epic or blocker and in the Assignee and Labels submenus of a touch and hold |
| Type a label the repository doesn't have in the Labels sheet | Create label “…” makes it in the repository and adds it |
| Type a status the board doesn't have in the Status sheet | Create status “…” makes it on the board on GitHub and moves the issue into it; **New Status…** at the end of an issue's Status submenu and of the new issue's status chip opens that sheet ready to type |
| Touch and hold a status in the Status sheet | Its icon and colour; also in a column's "…" and in the project's Statuses |
| Tap the date chip of an issue | Pick a due date: quick choices, a calendar, or typed in the search field |
| Touch and hold a reminder | Start the issue, mark it done or move it to tomorrow, without opening the app |
| Tap the plus beside an issue's sub-issues | A new sub-issue, or an issue that exists already |
| Tap the status circle of a sub-issue | Pick its status; Open or Closed for one on none of your boards |
| Tap the arrow beside a sub-issue | Unfold its own sub-issues under it, or fold them in again |
| Tap "…" beside the plus over an issue's sub-issues | **Select** several of them, or order them by priority, status, newest first or GitHub's order, in every issue |
| **Select** in that "…", or in a sub-issue's menu | Circles in place of their status: tap to pick several, **Select All** at the top, ✓ when done |
| While sub-issues are picked | **Change Parent Issue…** at the bottom moves all of them under another parent; "…" beside it, or touching and holding a picked one, sets their status, priority, assignee, labels, due date or milestone, or moves them into an epic or out of their parent |
| ⌘-click or Shift-click a sub-issue (iPad, with a pointer) | Pick several straight away; S, P, A, L, D and I change all of them, Esc lets them go |
| Pull down | Sync with GitHub now |
| Tap the description | Edit it in place, drawn as on GitHub; the bar above the keyboard has Aa for the Format panel, a checklist, a link, undo and redo, and more formatting on its next page |
| Tap a button on the left of the keyboard bar | Take off the style the caret is in, tick the line's checkbox, move a list item in or out, open the link |
| Tap at the end of bold text | Type on in bold: on the touch keyboard its stars stay hidden, and Delete takes the letter you see and keeps the bold |
| Tap a checkbox, a link, a table or a diagram in a description | Tick it, open it, or edit its source |
| Touch and hold a card, then drag (iPad) | Move it to another place or column |
| Touch and hold a sub-issue on an issue's page, then drop it onto another one | Put it, with any others picked, under that one |
| Touch and hold a card, then hold it a moment over the middle of another card | That card lights up: let go to make the dragged issue its sub-issue. It keeps its status, and the notice that says so undoes it. Over a card's top or bottom edge it goes above or below that card instead |
| The filter symbol in the bar of a board, list, milestone or the roadmap | **Only My Issues** shows only the issues assigned to you there and everywhere else, until you turn it off; **Filter…** and **Display** change the view. The symbol is filled while anything narrows the page |
| "…" in All Issues | Show it as a board or a list (on a wide iPad, the switch beside its name); on the board, the hidden columns, a tap away from coming back |
| "…" over a column of All Issues' board | Move it left or right, or hide it, on that device |
| Swipe sideways on a board, or tap a column in the strip over it (iPhone) | Turn to that column |
| Touch and hold a card, then drop it on a column in the strip (iPhone) | Move it there, first in that column; held over a column a moment, the board turns to it, to place the card among its cards |
| Tap the milestone chip of an issue | Put it into another milestone, or a new one |
| Tap the iteration chip of an issue | Put it into the current iteration, the next or a later one, or take it out; `⇧C` on an iPad keyboard |
| Touch and hold an epic's bar on the roadmap, then drag (iPad) | Move the epic and its unfinished issues to another milestone, or to Later |
| Tap a view on the project's page (iPhone), or in the sidebar (iPad) | Open it |
| Touch and hold a view on the project's page (iPhone) | Pin, filter, rename, duplicate, open on GitHub, delete |
| Swipe right on a view, milestone, All Issues or the roadmap on the project's page, or Pin in its "…" (iPhone) | Pin it to Home as a tile with its count; touch and hold the tile to unpin it |
| Tap the filter line over a view | Change the filter; **Save for Everyone** puts it on GitHub, **Reset** takes it back |
| The filter symbol in My Issues | Filter it, show it as the overview or a list, pick the overview's pages, group the list by status, project, priority or due date, and order it; "…" customizes its cards. A tap on its filter line changes the filter, **Clear Filter** takes it away |
| Swipe sideways on a card in My Issues, or tap a status icon beside its name | Turn to another column of its project; touch and hold the card to show the project or take the card out |
| Tap ‹ or › beside a view's cycle | The cycle before or after, until you save it |
| New View… on the project's page (iPhone), or in the project's "…" menu | A new view, starting from the one open |
| Tap a project on Home (iPhone) | Open it on the view used last, with the project's page a step back |
| Tap ‹ (iPhone) | Back: from a project's view, milestone or roadmap to the project's page, from there to Home, with the Inbox, My Issues and your pins as tiles, then your projects |
| Tap the search field at the foot of a screen (iPhone) | Search issues in every project by title or number, and projects by name; before you type, the issues you opened last |
| Tap a project in the sidebar (iPad) | Open it on its open view; its All Issues, views and milestones show under the projects |
| Tap yourself at the foot of the sidebar (iPad) | Your account, Sync Now and the settings |
| Change Icon… in a project's "…" menu, or touch and hold it on Home (iPhone) | Its glyph and colour: 257 glyphs in groups, with a search field; a colour keeps the sheet open, a glyph closes it |
| Touch and hold a project on Home (iPhone) or in the sidebar (iPad), or swipe it left | Hide it on that device, or show it again; hidden projects wait folded under "hidden" at the end of the projects, a tap unfolds them |
| Tap a pill at the top of the Inbox | Needs You, From You, Updates or All; the chosen one shows its name, the others their symbol and how many are unread |
| Tap a row of several issues in the Inbox | Show the issues your account was assigned to together one by one, or fold them again |
| Swipe right in the Inbox | Read, or unread |
| Swipe left in the Inbox | Archive, or snooze |
| Touch and hold in the Inbox | Read, snooze, archive, unsubscribe, and the issue's status, priority, assignee and labels |

## Not there yet

Cycles of their own beyond a view of one iteration, linked pull requests, file uploads, real-time updates and
notifications on screen for new Inbox entries are planned but not built. Also good to know in 1.1:

- Pull requests and draft issues appear on the board and can be moved, but their text is read-only.
- Images in descriptions of private repositories may not load, and pictures can't be pasted into a description: GitHub
  has no way for apps to upload them.
- VoiceOver reads a description's tables and diagrams as their Markdown; its checkboxes it reads and ticks.
- A view's order among the others, and its columns, grouping and sorting once it exists, can't be changed from the
  app: GitHub's API doesn't take them. The iPhone shows a roadmap view as a list, and board swimlanes aren't drawn.

## For contributors

```
GitIssues/                   The app target for Mac, iPhone and iPad: a few lines that show the scene, and the icons
GitIssuesUITests/            UI tests of the iPhone and iPad app, on the sample data
Packages/GitIssuesKit/
  Sources/GitIssuesKit/
    API/                     GitHub GraphQL client and sign-in
    Model/                   Records, what column and priority names mean, and dates typed in words
    Resources/               The String Catalog: every text the app shows, in nine languages
    Store/                   The local SQLite database (GRDB), and the sample data
    Sync/                    Sync engine, queued changes, three-way text merge
    UI/Shared/               The model and every action, design tokens, glyphs, the board's cards
    UI/Editor/               The Markdown editor, from Notebook: parsing, styling, layout, tables, diagrams, maths
    UI/Mac/                  The Mac's window, sidebar, AppKit issue table, palette, dropdowns and keys
    UI/iOS/                  The iPhone's Home and the iPad's sidebar, lists, boards, issue screen, sheets, search
                             and sign-in
  Sources/gi-cli/            Command-line tool for exercising sync without the UI
  Tests/                     Unit tests
Config/                      Build settings, Info.plist and entitlements
Design/                      Earlier icon variants, screenshots, social preview, the glossary
Website/                     The website on GitHub Pages: home, privacy policy, terms, support (each also in
                             de/, es/, fr/, ja/, ko/, pt-br/, ru/, zh-hans/), Impressum
Tools/                       The app icon, release builds, iOS tests, App Store and README screenshots,
                             TestFlight uploads, the String Catalog, the website's languages and board timing
fastlane/                    App Store releases: lanes, the listing's texts and the age rating
```

Everything under `UI/Shared` and `UI/Editor` and below `API`, `Model`, `Store` and `Sync` runs on all three devices, so a change there
applies everywhere. `UI/Mac` and `UI/iOS` are compiled for their platform only.

Every text the app shows is in `Packages/GitIssuesKit/Sources/GitIssuesKit/Resources/Localizable.xcstrings`, in
English with its translations and a comment saying where it appears. The code uses the symbols Xcode generates from
it, such as `Text(.newIssue)` or `String(localized: .syncedMinutesAgo(minutes: 3))`, because SwiftUI would look a
plain `Text("New Issue")` up in the app's bundle rather than the package's and never translate it. Add a text in
Xcode's catalog editor or with `Tools/strings.py add`, and translate it into every language, with the words in
[Design/glossary.md](Design/glossary.md). `swift test` fails when a text misses a language, when a translation's
placeholders don't match the English, or when English is written straight into a view.

Run the unit tests, and the iPhone and iPad UI tests (they create their simulators on first use):

```bash
cd Packages/GitIssuesKit && swift test
```

```bash
Tools/test-ios.sh
```

The images in this README are made by a script: it runs the Mac app on the sample data, records the scenes and lays
them out in light and dark, together with the iPhone and iPad screenshots from `Tools/app-store-screenshots.sh`, and
makes the website's pictures from the same screenshots. Run it again when a change shows in one of them (it brings the
app to the front for about two minutes):

```bash
Tools/readme-images.sh
```

The [website](https://lukaskaibel.github.io/issues-for-github/) is plain HTML and CSS in `Website/`, without a build
step; `.github/workflows/website.yml` publishes it to GitHub Pages when it changes on `main`. Every page but the
Impressum is there once per language (`Website/de/support/` …); `Tools/website-languages.py sync` writes the language
picker and the links between the languages into all of them. To look at it locally:

```bash
python3 -m http.server --directory Website
```

`gi-cli selftest` runs every kind of write end to end against GitHub. It only touches a project titled
"Git Issues Sandbox", which you create yourself with Status and Priority fields. Only debug builds show it: release
builds leave out the sandbox, the issues of its repositories and their notifications. `gi-cli inbox` lists your
notifications the way the Inbox reads them and changes nothing; `gi-cli inbox read|archive <thread id>` only acts on
notifications from the sandbox project's repositories.

See [CONTRIBUTING.md](CONTRIBUTING.md) for how to propose changes. The design choices behind sync are documented in
the source, starting with `Sync/SyncEngine.swift` and `Sync/Mutation.swift`.

## Versions

The project follows [semantic versioning](https://semver.org). Every release is tagged (`v0.1.0`) and described in
the [changelog](CHANGELOG.md). Since 1.0, a minor version (1.1) adds or changes features and a patch version (1.0.1)
only fixes what's broken.

## Acknowledgements

Built with [GRDB](https://github.com/groue/GRDB.swift),
[BeautifulMermaid](https://github.com/lukilabs/beautiful-mermaid-swift), which lays diagrams out with
[elk-swift](https://github.com/lukilabs/elk-swift) (Eclipse Public License 2.0; its source is at that link), and
[SwiftMath](https://github.com/mgriebling/SwiftMath). The Markdown editor comes from
[Notebook](https://github.com/lukaskaibel/notebook). The interaction design is inspired by [Linear](https://linear.app).

Issues is an independent project and is not affiliated with, endorsed by, or sponsored by GitHub or Linear.

## License

Copyright © 2026 Lukas Kaibel

Issues is free software: you can redistribute it and modify it under the terms of the
[GNU General Public License, version 3](LICENSE), as published by the Free Software Foundation. It comes with no
warranty of any kind; the licence has the details.

**Additional permission under GNU GPL version 3 section 7.** If you modify this program, or any covered work, by
linking or combining it with [elk-swift](https://github.com/lukilabs/elk-swift) (or a modified version of that
library), containing parts covered by the terms of the Eclipse Public License 2.0, the licensors of this program grant
you additional permission to convey the resulting work. Corresponding Source for a non-source form of such a
combination shall include the source code for the parts of elk-swift used as well as that of the covered work.

Issues was released under the [MIT License](https://github.com/lukaskaibel/issues-for-github/blob/a12f672/LICENSE)
until 27 October 2026. Copies from before then, up to commit `a12f672`, can still be used under that licence.

**Name and icon.** The licences cover the code, not the name "Issues" or the app icon, which belong to Lukas Kaibel. If
you publish a modified version, give it a name and an icon of its own, so that no one mistakes it for this app. Saying
that it's based on Issues is welcome.

Contributions come with terms of their own, so that Issues can be published on the App Store: see
[CONTRIBUTING.md](CONTRIBUTING.md#licensing-your-contribution).
