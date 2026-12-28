# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class ValueRecord < Data.define(:placement, :advance)
    def self.kerned(advance) = new(NONE.placement, advance)

    def +(other) =
      # Most glyphs have nothing to add to, and Ruby takes longer to make a
      # record than to do everything else for a glyph.
      equal?(NONE) ? other : plus(other.placement, other.advance)

    private def plus(shift, units) = ValueRecord.new(placement + shift, advance + units)

    def shift(pen, scale) =
      # A path's y goes down, and a subtraction from 0 keeps a glyph on the
      # baseline at 0.0, not -0.0.
      [pen + across(scale), 0.0 - up(scale)]

    private def across(scale) = placement.across * scale

    private def up(scale) = placement.up * scale

    NONE = new(Displacement.new(0, 0), 0)
  end
  private_constant :ValueRecord
end
