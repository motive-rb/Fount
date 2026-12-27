# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class PenMove < Data.define(:sort, :from, :to)
    def letter = Letter.new(string: sort.string, x: from, advance: to - from)

    def placed(scale) = PlacedGlyph.of(sort, from, scale)
  end
  private_constant :PenMove
end
