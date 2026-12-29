# Decisions

| Decided | Because |
|---|---|
| Extensions are separate programs that answer once | Blood has no stable plug-in format, any language works, and an idle extension costs nothing |
| Extensions have a standard, and a program that checks it | A rule nobody checks is a hope. The app and `sanguine check` read an extension through the same code, so they can't disagree |
| Only what can't work is refused; the rest is advice | An unknown field may be a slip, or may be from a newer Sanguine. The check tells an author, and the launcher carries on |
| `online` is shown, not enforced | Extensions are ordinary programs. Pretending to fence them in would be worse than saying so |
| The directory is a file in Git, and lists exact commits | It needs no server, its history is public, and what was looked at is what people get. An author can't change it afterwards without another look |
| Being listed isn't a promise of safety, and people are still asked | One careful look can't rule out every bad intention, and saying otherwise would make people careless |
| Updating an extension asks for permission again | It is a different program now |
| Script commands follow Raycast's format, with one permission for all | Hundreds exist already, and a second format would help nobody. They are files someone put there by hand, so asking for each would be noise |
| The rules think in English, and words are translated on the way out | One place does it, English costs nothing, and a missing translation shows English instead of a gap |
| Translations ship as drafts, and say so | Waiting for a native reader in each language would leave everyone in English. A plain request brings the readers |
| Emoji scroll by whole lines and show no names | The faces are what people look for. The name of the chosen one is at the foot |
| Requests are an argument, not stdin | Anyone can try an extension by hand with one line |
| Clipboard history is off until turned on | It keeps private things, so it should be someone's choice |
| Selection jumps, it doesn't glide | Animation here would make every key press feel late |
| The moving line means something is being looked up | It is the one flourish, so it should carry news |
| Sanguine says the chosen row itself | The keyboard stays in the search field, so VoiceOver sees no change to speak of. The interface library's live regions do nothing on macOS in Blood 0.0.25, and its announcements do |
| VoiceOver hears results after a pause in typing, and rows at once when moving | Speaking on each letter would talk over the letters |
| The speed test is in the app, with made-up data, and compares nothing | Anyone can run it without building, results mean the same on every Mac, and we haven't timed other launchers |
| Themes are repaired, not refused | A theme's author learns more from seeing it work |
| The icon is a slice of blood orange | *Sanguine* is French for the fruit, so it is blood-red and cheerful at once. A drop looked like blood donation |
| A small native half in Objective-C | Blood can't make a menu bar icon, count clipboard changes, paste for someone or watch for snippets yet |
| Exchange rates are kept, not asked for as you type | Answers stay instant, work offline, and never tell anyone what you typed |
| Translation waits for Return | Words leave the Mac only when someone means them to |
| Snippet shortcuts start with a colon, and expansion is off at first | Watching what is typed should be someone's choice, and nothing should expand by accident |
| What was picked for the same letters comes first, except above a whole name | One stray choice shouldn't stop `notes` from opening Notes. The whole name gives way once the pick is used more than it is. An alias settles it at once |
| When there are too many picks, one is forgotten, by how much and how lately its thing is used | It needs nothing new in the memory file, so older files are read as they are |
| Only Latin letters are compared without their accents | People leave those out when typing. In Hindi, Greek, Cyrillic and Japanese a mark can make another letter or word |
| *Find Files* leaves out other disks | Each disk has to be asked in turn, and one that is asleep or holds backups could hold up or crowd out the files on this Mac. It is worth doing once it can be timed on a real one |
| The app in front is asked for its selection, and made to copy only when it can't say | Reading it touches nothing. Copying borrows the clipboard for a moment, but it is the only way with browsers |
| *Use What's Selected* has no shortcut until someone gives it one | Any we chose would take keys from an app somebody uses |
| Case changes are pasted over the selection | It works in every app that can paste, and that app's own Undo takes it back |
| Shortcuts are saved with Return, not at once | A slip would otherwise take keys from every app |
| An app left out of clipboard history also counts if it was in front a moment ago | The clipboard is looked at about once a second. Losing one copy is better than keeping a private one |
| Clearing the clipboard history keeps what is pinned, turning it off doesn't | Pins are there to outlive clearing. Off has to mean that nothing is left |
| Timers sit below pinned things, and stopping one asks | What Return does on opening should never change under someone's hand |
| Stopping programs and clearing files always asks | They can lose work. Files go to the Trash |
| Only things always in the list are remembered, with the short text that found them | Those letters are how it learns what someone means. They stay in `state/` on this Mac. Reminders, translations and made-up passwords are never kept |
| No "free memory" button | macOS fills memory on purpose. Emptying it makes a Mac slower, so the list by memory is offered instead |
| No volume for each app | It needs an audio driver, which is a lot to ask someone to install |
| No automatic updates | Without a steady signature each update would lose people's permissions. Worth another look once releases are signed |
| Downloads come before a certificate | Building needs the exact Blood, which few people have. *Open Anyway* is one honest step, and nothing here removes macOS's warning for them |
| Settings can live in iCloud Drive, `state/` can't | Clips and habits belong to one Mac |
| An unreadable settings file is never written over | People edit these by hand, and a stray comma shouldn't cost them the rest |
