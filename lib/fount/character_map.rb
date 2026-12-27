# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class CharacterMap < Data.define(:bytes)
    # A face without a Unicode map maps every character to the missing
    # glyph, 0.
    UNMAPPED = Unmapped.new(0)

    def glyphs(text) = cast(text).map(&:glyph)

    def cast(text) = mapping.then { |map| Spelling.each(text.encode(Encoding::UTF_8)).flat_map { it.cast(map) } }

    private def mapping = choice&.mapping || UNMAPPED

    private def choice = readable.min_by(&:rank)

    private def readable = unicode.map(&:subtable).select(&:readable?)

    private def unicode = EncodingRecord.all(bytes).select(&:unicode?)
  end
  private_constant :CharacterMap
end
