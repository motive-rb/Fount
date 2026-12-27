# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Compositor < Data.define(:tables, :kerning)
    def run(text) = cast(text).then { set(it, it.map(&:glyph), CastLetter.characters(it)) }

    private def set(cast, glyphs, text) = Run.of(cast, advances.advances(glyphs), adjustments(text, glyphs))

    private def adjustments(text, glyphs) =
      # Chrome sets each run of a script apart, so no pair kerns across two
      # runs.
      ScriptRuns.of(text).each.flat_map { |script, run| kerned(script, glyphs[run].to_a) }

    private def kerned(script, glyphs) = kerning.for(script).adjustments(glyphs)

    private def cast(text) = CharacterMap.new(tables["cmap"]).cast(text)

    private def advances = HorizontalMetrics.of(tables)
  end
  private_constant :Compositor
end
