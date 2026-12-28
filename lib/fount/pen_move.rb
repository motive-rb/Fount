# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class PenMove < Data.define(:sort, :kerning, :stops)
    def letter = Letter.new(string: sort.string, x: from, advance: to - from)

    def placed(scale) = PlacedGlyph.new(sort.glyph, kerning.shift(from, scale))

    private def from = stops.fetch(0)

    private def to = stops.fetch(1)
  end
  private_constant :PenMove
end
