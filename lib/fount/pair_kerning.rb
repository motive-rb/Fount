# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class PairKerning < Data.define(:lookups)
    def adjustments(glyphs) =
      # Each lookup adjusts the glyphs as the lookups before it left them, in
      # the order of the lookup list.
      lookups.each_with_object(Array.new(glyphs.size, ValueRecord::NONE)) { |lookup, adjusted| lookup.apply(glyphs, adjusted) }
  end
  private_constant :PairKerning
end
