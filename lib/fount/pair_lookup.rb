# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class PairLookup
    attr_reader :subtables

    def initialize(subtables)
      @subtables = subtables
      @adjustments = KeptPairs.new { adjustment(it) }
    end

    def apply(glyphs, adjusted)
      # The next pair the lookup tries starts at the second glyph of the
      # pair before, unless that pair was set whole.
      whole = false
      @adjustments.among(glyphs).each_with_index { |adjustment, index| whole = !whole && adjustment.add(adjusted, index) }
    end

    private def adjustment(pair) =
      # The first subtable with an adjustment for a pair gives it.
      subtables.lazy.filter_map { it.adjustment(pair) }.first || NoAdjustment
  end
  private_constant :PairLookup
end
