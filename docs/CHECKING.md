# What only a person can check

Tests cover the rules, and the gallery covers the screens. Nothing automatic drives a real desktop, so before a release someone goes through this on a Mac. Ten minutes is enough.

Copy the list into the release pull request, tick what works, and write what you saw beside what doesn't.

**The download**
- [ ] The draft's zip, downloaded in a browser, opens by following its own notes
- [ ] ⌥Space works, and pasting works once Accessibility is allowed

**The panel**
- [ ] ⌥Space opens it over a full-screen app, and closes it again. Typing works at once
- [ ] Return on an app opens it. Esc returns you to the app you were in, with its cursor where it was
- [ ] The menu bar orange slice shows, in light and dark, opens Settings and quits
- [ ] A changed shortcut works without a restart
- [ ] Start at Login: log out and in. It is running, and the panel stayed closed

**Finding files**
- [ ] *Find Files* finds a file in iCloud Drive and one kept by an app there, such as Pages, and says *iCloud Drive/…*. Return opens it
- [ ] Nothing from `~/Library` is listed otherwise, and a common word such as `report` still answers quickly
- [ ] With Dropbox, Google Drive or OneDrive on this Mac, a file kept there is found and says the service's name
- [ ] *Search Inside Files* finds a document by a word in it, within a few seconds
- [ ] Rename a file, give it a name that is taken (it refuses), and change only its capitals. Move it to the Trash (it asks), then *Put Back* in Finder works
- [ ] A file with an accent in its name is found with and without typing the accent

**What is selected**
- [ ] Give *Use What's Selected* a shortcut. With words selected in Notes, then in Safari or Chrome, the shortcut shows those words
- [ ] What you had copied before is still on the clipboard, and nothing new is in Clipboard History
- [ ] *Make It UPPER CASE* changes the words in place, and ⌘Z in that app takes it back
- [ ] With files selected in Finder, the first time asks for Automation. After that it lists them, and typing filters the list at once
- [ ] With nothing selected, and in a password field, it says nothing is selected

**Shortcuts**
- [ ] ⌘K, *Give It a Shortcut*: ⌥ with a letter, ⌘ with a letter and F5 each show as pressed. The old shortcut for Sanguine can be pressed there without closing the panel
- [ ] After Return the new keys work from another app, and typing in the search field works at once
- [ ] Keys another app has taken say so

**Words and the clipboard**
- [ ] Copy in one app: Clipboard History names it. Choose *Never Keep Copies from* it, copy there and switch away quickly: it isn't kept. Settings lets it in again
- [ ] Pin something, then clear: it is still there. Turn history off: it is gone
- [ ] Paste a snippet into another app. What you had copied before is still on the clipboard
- [ ] Clipboard History keeps text, a screenshot and a file from Finder, and pastes each one back
- [ ] A password copied from a password manager isn't in it
- [ ] With Expand Snippets Anywhere on, a shortcut turns into its snippet in Notes and in a browser. `::` opens emoji

**Emoji**
- [ ] The grid shows color emoji, evenly spaced. Arrows go every way, and Return pastes into the app behind
- [ ] The one you used is first the next time

**VoiceOver** (⌘F5 turns it on and off)
- [ ] Opening the panel names the search field, then the first row. Each arrow says the row it reaches and cuts off the last one
- [ ] While typing, letters are said as usual. After a short pause the first result is said, once
- [ ] ⌘K says the first action, arrows say the others, and *Empty Trash* says its question before anything happens
- [ ] A message at the foot is said, good or bad. A running timer isn't read out every second
- [ ] With VoiceOver's own cursor, the rows are inside *Results*, the chosen one is said to be selected, each emoji has its name, and VO-Space chooses a row
- [ ] With another language chosen, the rows and *2 of 8* are said in it, in a voice that suits it
- [ ] All of this also works when the panel is opened over another app, not only over Finder

**Extensions**
- [ ] *Create Extension*, then Return: it works. In its folder, `sanguine check . --run` asks only for a description and an author
- [ ] Take a comma out of its extension.json and reload: *Extensions* says which line
- [ ] `sanguine check --run` on *Ports* has nothing to fix, and stopping a program asks twice
- [ ] *Browse Extensions* lists some. Install *Busy Programs*, allow it, and it works. The list then says *Installed*
- [ ] In *Extensions*, move it to the Trash (it asks). It is gone from the list, and *Put Back* in Finder works
- [ ] With Wi-Fi off, *Browse Extensions* says what to do

**Scripts**
- [ ] Put a script from Raycast's collection in `~/.config/sanguine/scripts` and reload. It asks before the first one runs, then works
- [ ] One with an argument asks for it, and gets what you typed with its quotes and spaces
- [ ] A `silent` one closes the panel and sends a notification

**Languages**
- [ ] Settings, Language: Return goes through them. The menu bar's menu follows
- [ ] In Hindi and Japanese the letters are drawn properly, and typing in that language finds commands and apps
- [ ] With macOS itself in another language, Sanguine starts in it, and apps have the names Finder shows

**Reaching other things**
- [ ] `tabs`, `windows` and `menu items` list real ones, and choosing one goes there
- [ ] `bookmarks` and `history`, with and without Full Disk Access
- [ ] `left half`, then `split` with two open apps
- [ ] `what's next`, and `remind me to test this in 5 minutes`

**The Mac**
- [ ] `volume 30`, `brightness 50`, `dark mode`, `awake 5 min`, then *Let This Mac Sleep Again*
- [ ] `kill` a harmless app: it asks, then stops it. `port` with a server running
- [ ] `timer 1 min`: a countdown at the top, then a notification with a sound
- [ ] `ping`, `dns`, `speed test`, `space radar`, `junk` (look only)

**Going online**
- [ ] `$100 in eur` with a time beside the rate. Turn Wi-Fi off: it still answers
- [ ] `hello in italian`: nothing is sent until Return

**Saying no**
- [ ] Refuse a permission. The row says what to do next
