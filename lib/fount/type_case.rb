# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class TypeCase
    ROOM = 4_096

    def initialize(tables)
      @tables = tables
      @sorts = Kept.up_to(ROOM) { |spelling| cast(spelling) }
    end

    def sorts(text) = Spellings.in(text.encode(Encoding::UTF_8)).flat_map { @sorts[it] }

    private def cast(spelling) = letters(spelling).map { Sort.new(it, advances.advance(it.glyph)) }

    private def letters(spelling) = CharacterMap.new(@tables["cmap"]).cast(spelling)

    private def advances = HorizontalMetrics.of(@tables)
  end
  private_constant :TypeCase
end
