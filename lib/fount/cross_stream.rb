# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class CrossStream < Data.define(:sets)
    # The value that puts what follows back on the baseline.
    RESET = -32_768

    # How far up each of +glyphs+ is shifted: by the pairs before it.
    def shifts(glyphs)
      # Core Text keeps a shift for every glyph after the pair, until a pair
      # resets it.
      shift = 0
      [0, *glyphs.each_cons(2).map { shift = shifted(shift, it) }]
    end

    private def shifted(shift, pair) = values(pair).then { it.include?(RESET) ? 0 : shift + it.sum }

    private def values(pair) = sets.map { it.value(pair) }
  end
  private_constant :CrossStream
end
