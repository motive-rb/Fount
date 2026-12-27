# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class PlacedGlyph < Data.define(:glyph, :shift)
    # An outline's y goes up from the baseline, and a path's goes down.
    TURNED = Transform.of([[1.0, 0.0], [0.0, -1.0]])

    def self.of(sort, pen, scale) = new(sort.glyph, sort.kerning.shift(pen, scale))

    def commands(shapes) = shapes.fetch(glyph).contours.flat_map { drawn(it) }

    private def drawn(contour) = ContourCommands.new(moved(contour.segments)).to_a

    private def moved(segments) = Relocation.new(TURNED.moved(shift)).segments(segments)
  end
  private_constant :PlacedGlyph
end
