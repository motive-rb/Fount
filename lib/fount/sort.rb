# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Sort < Data.define(:cast, :advance, :kerning)
    def set(pen, scale) =
      # Core Text moves the pen by a glyph's advance and then by its kerning,
      # each scaled to the size, and moving it in that order keeps every bit
      # of where the pen ends up.
      pen + (advance * scale) + (kerned * scale)

    def move(pen, scale) = PenMove.new(self, pen, set(pen, scale))

    def string = cast.string

    def glyph = cast.glyph

    private def kerned = kerning.advance
  end
  private_constant :Sort
end
