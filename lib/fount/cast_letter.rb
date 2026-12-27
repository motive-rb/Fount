# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class CastLetter < Data.define(:string, :character, :glyph)
    def self.of(character, map, string = character) = new(string, character, map.glyph(character.ord))

    def self.characters(letters) = letters.map(&:character).join

    def missing? = glyph.zero?
  end
  private_constant :CastLetter
end
