# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Letterforms < Data.define(:tables)
    def outline(character, scale) = Outlines.of(tables).outline(glyph(character), scale)

    def path(placed, scale) = Path.new(commands(placed, shapes(placed.map(&:glyph), scale)))

    private def commands(placed, shapes) = placed.flat_map { it.commands(shapes) }

    # Each glyph is read once, however often it is drawn.
    private def shapes(glyphs, scale)
      outlines = Outlines.of(tables)
      glyphs.uniq.to_h { [it, outlines.outline(it, scale)] }
    end

    private def glyph(character) = glyphs(character).then { it.one? ? it.sum : raise(ArgumentError, "an outline is of 1 character, not #{it.size}") }

    private def glyphs(text) = CharacterMap.new(tables["cmap"]).glyphs(text)
  end
  private_constant :Letterforms
end
