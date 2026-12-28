# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class KeptPairs
    ROOM = 32_768

    GLYPHS = 1 << 40

    def initialize
      # A pair's key is one number, since Ruby takes several times as long to
      # find an Array in a Hash. No character map can give a glyph as high as
      # GLYPHS, so no two pairs have the same key.
      @kept = Kept.up_to(ROOM) { |key| yield(key.divmod(GLYPHS)) }
    end

    def among(glyphs) = glyphs.each_cons(2).map { |first, second| of(first.to_i, second.to_i) }

    private def of(first, second) = @kept[(first * GLYPHS) + second]
  end
  private_constant :KeptPairs
end
