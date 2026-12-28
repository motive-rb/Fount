# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class CastLetter < Data.define(:string, :glyph, :script)
    def self.of(character, map, string = character) = new(string, map.glyph(character.ord), Script.of(character))

    def missing? = glyph.zero?
  end
  private_constant :CastLetter
end
