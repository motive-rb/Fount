# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Run < Data.define(:glyphs, :advances, :kerning)
    def width(scale) =
      # Array#sum would compensate for rounding as it adds, which Core Text
      # doesn't.
      sorts.reduce(0.0) { |pen, sort| sort.set(pen, scale) }

    def letters(characters, scale) = moves(scale).each_with_index.map { |move, index| move.letter(characters.fetch(index)) }

    def placed(scale) = moves(scale).each_with_index.map { |move, index| placed_glyph(index, move.from, scale) }

    private def placed_glyph(index, pen, scale) = PlacedGlyph.new(glyphs.fetch(index), kerning.fetch(index).shift(pen, scale))

    private def moves(scale)
      pen = 0.0
      sorts.map { |sort| sort.move(pen, scale).tap { pen = it.to } }
    end

    private def sorts = advances.each_with_index.map { |advance, index| Sort.new(advance, kerning.fetch(index)) }
  end
  private_constant :Run
end
