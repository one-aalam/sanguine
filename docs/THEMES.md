# Making a theme

A theme is one JSON file in `~/.config/sanguine/themes`. Copy one from [examples/themes](../examples/themes), change it, choose *Reload Settings and Extensions*, then *Change Theme*.

```json
{
  "name": "Howrah Dusk",
  "dark": true,
  "background": "#17141f",
  "text": "#f4eee6",
  "accent": "#ff9d5c"
}
```

Those are the only fields you need. The rest are worked out from them:

| Field | What it colors | Unless you say |
|---|---|---|
| `muted` | notes and labels | text, softened |
| `selection` | the chosen row | a little accent in the background |
| `border` | lines and the panel's edge | a little text in the background |
| `radius` | how round the corners are, 0 to 32 | 18 |
| `glass` | how much of the desktop glows through, 0 to 0.35 | 0 |
| `font` | an installed font's name | the system font |

Colors are written `#rrggbb` or `#rgb`.

**It will always be readable.** Words must stand out from both the background and the chosen row: 7 to 1 for text, 4.5 to 1 for notes. If a color falls short, Sanguine moves it just far enough, and says so in the list. The accent is left as you wrote it for the marker beside the chosen row, and adjusted only where it is used for words.

The file's name is the theme's id. A file named like a built in theme, such as `ivory.json`, replaces it.
