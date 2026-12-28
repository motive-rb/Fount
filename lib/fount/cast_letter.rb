# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class CastLetter < Data.define(:string, :glyph, :script)
    IGNORABLE = /\A\p{Default_Ignorable_Code_Point}\z/

    def self.of(character, map, string = character) = new(string, map.glyph(character.ord), Script.of(character))

    def missing? = glyph.zero?

    def ignorable? = string.match?(IGNORABLE)

    def sort(advances) = ignorable? ? IgnorableSort.new(self) : Sort.new(self, advances.advance(glyph))

    def outline(outlines, scale) = ignorable? ? Outline.new([]) : outlines.outline(glyph, scale)
  end
  private_constant :CastLetter
end
