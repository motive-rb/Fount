# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Sort < Data.define(:cast, :advance)
    def set(pen, kerning, scale) =
      # Core Text moves the pen by a glyph's advance and then by its kerning,
      # each scaled to the size, and moving it in that order keeps every bit
      # of where the pen ends up.
      pen + (advance * scale) + (kerning.advance * scale)

    def string =
      # A face keeps its sorts, and a caller may change the string it gets.
      cast.string.dup

    def script = cast.script

    def glyph = cast.glyph

    def kerned = [self]

    def kerning = yield

    def placed(at) = PlacedGlyph.new(glyph, at)
  end
  private_constant :Sort
end
