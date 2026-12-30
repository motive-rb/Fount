# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.9.1] - 2026-12-30

### Added

- Fount is on RubyGems.org: run `gem install fount`, or `bundle add fount` in a project with a `Gemfile`.

## [0.9.0] - 2026-12-28

### Changed

- **Breaking:** `Fount::Library#face` raises `ArgumentError`, not `KeyError`, for a width, a style, or a generic family that isn't one of those it takes, and its message lists them. `KeyError` now means only that no face of the family is there, so if you rescued it for a wrong argument, rescue `ArgumentError`.

## [0.8.0] - 2026-12-28

### Changed

- **Breaking:** `Fount::Font`, `Fount::Face`, `Fount::Metrics`, and `Fount::FontFile` no longer have `members` or `with`. `members` listed private parts, and `with` made a broken object. Get another size of a font with `face.at(size)`.
- **Breaking:** `Fount::FontFile` has a public `path`, as you gave it, and no longer has `to_h` or pattern matching.
- **Breaking:** A `Fount::Point` is made with `on_curve:`, and its `to_h` and pattern matching say `on_curve`, where they were `on_curve?:`. `on_curve?` still asks it.
- **Breaking:** `Fount::Library#directories` gives a frozen array, the library's copy of what you gave it, so changing either no longer changes where the library looks.

### Fixed

- Two `Fount::Face` objects for the same face of the same font file are equal, and one Hash key, however you found each. A face read twice from its file was two that weren't equal.
- Two `Fount::Font` objects are equal when their faces are and their sizes are the same number, so `face.at(100)` and `face.at(100.0)` are one Hash key.

## [0.7.3] - 2026-12-28

### Fixed

- A character that Unicode says to ignore, such as a soft hyphen, a zero-width space or joiner, a word joiner, or a variation selector, takes no room and draws nothing. `Fount::Font#width` could count the width of a hyphen or of the face's missing glyph for one, so text pasted from a web page came out too wide, and centered text stood off center. `letters` still gives a `Fount::Letter` for each, with an advance of 0, the letters on either side are kerned as though it weren't there, and `outline` gives one an empty outline.

## [0.7.2] - 2026-12-28

### Changed

- The reference has a page for each class you can use, and for no private class or module. It's made from the signatures, so it no longer shows the source of Fount's methods.

## [0.7.1] - 2026-12-28

### Changed

- When you type-check against Fount, you get the signatures of the classes you can use, and of no private class or module. Each of those classes declares what you can call on it, such as `inspect` and `to_h`. If your signatures name a private one, such as `Fount::Printed::_Printer`, take it out.

## [0.7.0] - 2026-12-28

### Changed

- **Breaking:** `to_h` and pattern matching give what you can read in public, and nothing private. A `Fount::Font` gives `em`, `ascent`, `descent`, `line_gap`, `cap_height`, and `x_height`, where it gave `measures`, `compositor`, and `letterforms`. A `Fount::Face` gives `family`, `style`, `weight`, `width`, `italic`, and `variations`, where it gave `tables` and `compositor`. A face's `metrics` give their measures, where they gave `tables`. A `Fount::FontFile` gives nothing, where it gave `path`.

## [0.6.6] - 2026-12-28

### Changed

- A `Fount::Library` prints the folders it looks in, a `Fount::FontFile` its path, and a face's `metrics` their measures. Printing one never raises an error.

## [0.6.5] - 2026-12-28

### Changed

- A `Fount::Face` and a `Fount::Font` print on one line, such as `#<Fount::Font Helvetica Neue Bold, weight 700, at 24.0>`, where they printed every table read from the font file, hundreds of thousands of characters.

## [0.6.4] - 2026-12-28

### Changed

- `Fount::Font#width` takes less than a tenth as long as in 0.6.3, and gives the same width, so you can lay out a paragraph while a window changes size, or ask where words are on each frame of a film. `letters` is faster too. A face reads each letter from its font file once, so the first text you measure in it can take longer than the rest.

## [0.6.3] - 2026-12-28

### Changed

- A face keeps the kerning of a limited number of pairs of characters, so a program that measures text for hours doesn't use more and more memory for it. It kept every pair it had measured.

## [0.6.2] - 2026-12-28

### Added

- `Fount::Face#variations` gives the weight, width, and other settings of a variable font that a face measures and draws, by the tag of each axis, such as `{ "wght" => 400.0 }`. It's empty for a font that doesn't vary, so when you ask `Fount::Library#face` for a weight, check `variations.any?`: when it's true, the font file may have that weight although the face is of another.

## [0.6.1] - 2026-12-27

### Fixed

- A letter written with a combining accent, such as an e followed by U+0301, measures and draws as the letter written as one character, such as é, where the face has a glyph for it. It was set as two characters, which in some faces, such as Hoefler Text and Menlo, made the text too wide, with the accent beside its letter. `Fount::Font#width`, `letters`, `path`, and `outline`, and `Fount::Face#outline`, all do this, and `letters` gives one `Fount::Letter` for such a letter, whose `string` is what you wrote.

## [0.6.0] - 2026-12-27

### Removed

- **Breaking:** `Fount::Font#path` no longer moves letters up or down by the cross-stream pairs of a `kern` table, so it shifts a letter only as the font file's `GPOS` table says.

## [0.5.2] - 2026-12-27

### Added

- `Fount::Font#path` gives the outline of a whole string at the font's size as a `Fount::Path`: its `commands` are moves, lines, cubic curves, and closes, with y going down. Each letter is where `letters` says it starts, shifted as the font file's pair kerning says, up and down by cross-stream pairs of a `kern` table too.

## [0.5.1] - 2026-12-27

### Added

- `Fount::Font#path` gives the outline of a whole string at the font's size as a `Fount::Path`: its `commands` are moves, lines, cubic curves, and closes, with y going down. Each letter is where `letters` says it starts, shifted as the font file's pair kerning says.

## [0.5.0] - 2026-12-27

### Changed

- **Breaking:** The last letter of `Fount::Font#letters` ends at `width` as closely as Floats add up, where 0.4.2 ends it there to the last bit of the Float in most fonts. Each letter starts where the one before it ended, so compare the end of the last letter with `width` within a small delta.

## [0.4.2] - 2026-12-27

### Added

- `Fount::Font#letters` gives where each letter of a string starts and how far it moves the pen, kerning included, as a `Fount::Letter` for each character, with its `string`, `x`, and `advance`.

## [0.4.1] - 2026-12-27

### Added

- `Fount::Library#face` takes one of CSS's generic families as a Symbol, such as `:system_ui` or `:monospace`, and gives a face of a family that stands for it on your system. A String is still a family's name.

### Fixed

- `Fount::Font#width` raises `Fount::Malformed` for a face whose horizontal metrics have no advances, where it gave a number read from the wrong place in the font file.
- `Fount::Face#weight` is from 1 to 1000 for a face whose weight class is outside that range, and `Fount::Library#face` matches the face by the same weight. Such a face has the weight of one without an `OS/2` table: 700 when its font header marks it bold, and 400 when it doesn't, which a style name such as Light corrects. macOS's Apple Chancery has 400, where 0.4.0 gives 0.
- `Fount::Face#family` and `Fount::Face#style` read the language tags of a font file's names, such as `en` or `zh-Hant-HK`, so a name tagged as English comes with the other English names instead of those in another language. A name of the Unicode platform with a tag for another language now comes after the English names for the Macintosh, where 0.4.0 puts it before them.

### Security

- `Fount::Malformed` is raised for a CFF or CFF2 glyph that runs more than 131,070 bytes in all, counting a subroutine each time it's called, where the limit in 0.4.0 is 655,350, so one outline from a crafted file of 8 KB can't take 7 seconds, or 1.8 GB of your program's memory. A glyph may still have the longest charstring that its format allows, 65,535 bytes, and as much again in subroutines.
- A font collection whose faces share their tables no longer makes Fount read them again, and keep another copy, for each face, so a crafted collection of 133 KB can't keep `Fount::Library#face` busy for 40 seconds or use up 550 MB of your program's memory. A file whose tables overlap so much that they add up to more than twice its size is malformed: the library passes it over, and `Fount::FontFile#faces` or the methods of its faces raise `Fount::Malformed`.
- `Fount::Font#width` raises `Fount::Malformed` for a kerning table that has a subtable of 0 bytes, or of fewer than its header takes up, before another. It raised `SystemStackError`, which a program that rescues `StandardError` doesn't rescue, so a crafted file of a few hundred bytes could end your program. A long run of sound subtables raised it too, and is read now.
- Kerning features of a font's `GPOS` table that have their lookups in common no longer make `Fount::Font#width` list those lookups again for each feature, so a crafted file of 32 KB can't use up 80 MB of your program's memory. A table whose features' lists of lookups overlap, and are longer together than the table, is malformed, and `width` raises `Fount::Malformed`.
- Lookups in a `GPOS` table that are in the same place, or that list one subtable many times, no longer make `Fount::Font#width` read the lookup or the subtable again each time, so a crafted file of 18 KB can't keep it busy for 40 seconds or use up 1.2 GB of your program's memory. A table whose lookups' lists of subtables overlap, and are longer together than the table, is malformed, and `width` raises `Fount::Malformed`.

## [0.4.0] - 2026-12-22

### Added

- `Fount::Face#width` gives a face's width as one of the keywords that `Fount::Library#face` takes, such as `:condensed`, so you can tell whether you got the width you asked for.
- `Fount::Face#outline` and `Fount::Font#outline` read CFF2 outlines too, the version of CFF that a variable font can have. Their curves are cubic. A variable font's outlines are those of its default instance.

### Changed

- The first call to `Fount::Library#face` takes about a quarter as long as in 0.3.0 in macOS's system fonts, and about a third as long among thousands of font files. The library reads the weights, widths, and styles of only the families you ask for, the first time you ask for each.

### Fixed

- `Fount::Font` and `Fount::Metrics` give the cap height and x-height of a face in CFF2 outlines whose `OS/2` table lacks them, from the tops of its H and x, where they gave 0. They raise `Fount::Malformed` when they can't follow those outlines.

### Removed

- **Breaking:** `Fount::Outline` no longer has `fill_rule`, and `Fount::Outline.new` takes the contours alone. Fill every outline by the nonzero rule, all of its contours together. By the even-odd rule, which `fill_rule` gave for a CFF outline, a glyph whose contours overlap has holes where they do.

### Security

- `Fount::Malformed` is raised for a CFF or CFF2 glyph whose charstring or a subroutine is longer than 65,535 bytes, or that runs more than 655,350 bytes in all, counting a subroutine each time it's called. The limit on a glyph no longer grows with the size of its font file, by which a large crafted file could make one outline take far more time and memory than any real glyph does.
- Names in a font file that share one long string, or whose strings overlap, no longer make Fount copy the string for each name, so a crafted file of 77 KB can't use up 100 MB of your program's memory when `Fount::Library` looks for a face or you ask a `Fount::Face` for its names. A file whose family names, or style names, add up to more than its whole naming table is malformed: the library passes it over, and the face raises `Fount::Malformed`.

## [0.3.0] - 2026-12-22

### Added

- `Fount::Face#outline` and `Fount::Font#outline` give the outline of a character's glyph, in design units or at the font's size, as a `Fount::Outline` of contours. `Fount::Contour#points` are the points the font file records, and `Fount::Contour#segments` are the lines and curves they make. They read TrueType outlines.
- `Fount::Unsupported` is raised for the outline of a face without TrueType outlines, such as one in CFF outlines.
- `Fount::Library#face` takes `width:`, one of CSS's keywords from `:ultra_condensed` to `:ultra_expanded`, and matches it before the style and the weight, as CSS Fonts 4's font matching does: `library.face("Papyrus", width: :condensed)` gives Papyrus Condensed on macOS.
- `Fount::Face#outline` and `Fount::Font#outline` read CFF outlines too, such as those of Hiragino Sans on macOS. Their curves are cubic, with two control points each, and their `Fount::Outline#fill_rule` is `:even_odd`.

### Fixed

- **Breaking:** `Fount::Face#weight` and `Fount::Face#italic?` read a face's style names where its tables leave out its weight or its slant, so they and `Fount::Library#face` can answer differently than in 0.2.0: Bangla MN Bold on macOS has the weight 700 where 0.2.0 gives 400, and Helvetica Neue Medium Italic is italic. Only a face whose weight would otherwise be 400 takes its weight from a style name.
- **Breaking:** `Fount::Face#family` and `Fount::Face#style` take the Macintosh's English name before a Windows name in another language, so they can return a different name than in 0.2.0: for the style of Thonburi Bold on macOS, "Bold" where 0.2.0 gives "粗體".
- `Fount::Font` and `Fount::Metrics` give the cap height and x-height of a face in CFF outlines whose `OS/2` table lacks them, from the tops of its H and x, where they gave 0. They raise `Fount::Malformed` when they can't follow those outlines.

### Security

- A table, or a collection's list of faces, that runs past the end of its font file no longer makes Fount allocate its whole length, which can be gigabytes, before it raises `Fount::Malformed`, so a crafted file of a few bytes can't use up your program's memory that way.

## [0.2.0] - 2026-12-22

### Fixed

- **Breaking:** `Fount::Library#face` narrows a family by width before style and weight, as CSS Fonts 4's font matching does for normal width, so it can return a different face than before: for Papyrus on macOS, Regular where it returned Condensed.
- **Breaking:** Of a family's faces alike in width, style, and weight, `Fount::Library#face` prefers one whose family name (name ID 1) is the family you ask for, and then one of a Regular, Italic, or Bold style name, instead of the first it reads: for Hoefler Text on macOS, Regular where it returned Ornaments.
- **Breaking:** `Fount::Face#family` and `Fount::Face#style` can return a different name for a face whose font file has names for the Unicode platform: they give its name for Windows in American English first, then the Unicode platform's, then one in another language.
- `Fount::Face` reads the names a font file has for the Unicode platform, so `Fount::Library#face` finds a face by them, and a face with no other family name has a family.

## [0.1.0] - 2026-12-22

### Added

- `Fount::Library` finds a face by family, weight, and style, as CSS Fonts 4's font matching chooses one, in the directories you give it or in the standard font directories of macOS, Linux, and Windows.
- `Fount::FontFile` reads the faces in a TrueType or OpenType font file or a font collection, each a `Fount::Face` with its family, style, weight, and slant.
- `Fount::Face#at` gives a `Fount::Font`, a face at a size, with its em, ascent, descent, line gap, cap height, and x-height.
- `Fount::Font#width` measures a string from its characters' advances and the kerning between each pair, as Core Text kerns.
- `Fount::Face#metrics` gives a face's measures in its design units.
- `Fount::Malformed` is raised for a file that can't be read as a font.

[Unreleased]: https://github.com/motive-rb/Fount/compare/v0.9.1...HEAD
[0.9.1]: https://github.com/motive-rb/Fount/releases/tag/v0.9.1
[0.9.0]: https://github.com/motive-rb/Fount/releases/tag/v0.9.0
[0.8.0]: https://github.com/motive-rb/Fount/releases/tag/v0.8.0
[0.7.3]: https://github.com/motive-rb/Fount/releases/tag/v0.7.3
[0.7.2]: https://github.com/motive-rb/Fount/releases/tag/v0.7.2
[0.7.1]: https://github.com/motive-rb/Fount/releases/tag/v0.7.1
[0.7.0]: https://github.com/motive-rb/Fount/releases/tag/v0.7.0
[0.6.6]: https://github.com/motive-rb/Fount/releases/tag/v0.6.6
[0.6.5]: https://github.com/motive-rb/Fount/releases/tag/v0.6.5
[0.6.4]: https://github.com/motive-rb/Fount/releases/tag/v0.6.4
[0.6.3]: https://github.com/motive-rb/Fount/releases/tag/v0.6.3
[0.6.2]: https://github.com/motive-rb/Fount/releases/tag/v0.6.2
[0.6.1]: https://github.com/motive-rb/Fount/releases/tag/v0.6.1
[0.6.0]: https://github.com/motive-rb/Fount/releases/tag/v0.6.0
[0.5.2]: https://github.com/motive-rb/Fount/releases/tag/v0.5.2
[0.5.1]: https://github.com/motive-rb/Fount/releases/tag/v0.5.1
[0.5.0]: https://github.com/motive-rb/Fount/releases/tag/v0.5.0
[0.4.2]: https://github.com/motive-rb/Fount/releases/tag/v0.4.2
[0.4.1]: https://github.com/motive-rb/Fount/releases/tag/v0.4.1
[0.4.0]: https://github.com/motive-rb/Fount/releases/tag/v0.4.0
[0.3.0]: https://github.com/motive-rb/Fount/releases/tag/v0.3.0
[0.2.0]: https://github.com/motive-rb/Fount/releases/tag/v0.2.0
[0.1.0]: https://github.com/motive-rb/Fount/releases/tag/v0.1.0
