# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Spelling < Data.define(:string)
    # A grapheme cluster takes in a format character beside its letter, such as
    # a zero width non-joiner, which would keep NFC from giving one character
    # for the letter, so format characters are split off first.
    def self.each(text) = text.split(/(\p{Cf})/).flat_map { it.to_s.grapheme_clusters }.map { new(it) }

    def cast(map) = (string.length > 1) ? together(map) : apart(map)

    private def together(map) = whole(map).reject(&:missing?).then { it.empty? ? apart(map) : it }

    private def apart(map) = string.each_char.map { CastLetter.of(it, map) }

    private def whole(map) = composed.map { CastLetter.of(it, map, string) }

    private def composed = candidates.compact.grep(/\A.\z/m).take(1)

    private def candidates = [string.unicode_normalize(:nfc), CompositionExclusions::BY_PARTS[string.unicode_normalize(:nfd)]]
  end
  private_constant :Spelling
end
