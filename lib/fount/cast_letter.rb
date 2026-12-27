# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class CastLetter < Data.define(:string, :glyph)
    def self.of(character, map) = new(character, map.glyph(character.ord))
  end
  private_constant :CastLetter
end
