# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Compositor
    def initialize(tables)
      @type_case = TypeCase.new(tables)
      @kerning = Kerning.new(tables)
    end

    def run(text) = @type_case.sorts(text).then { Run.new(it, kerning(it)) }

    private def kerning(sorts)
      adjustments = by_run(sorts)
      sorts.map { |sort| sort.kerning { adjustments.next } }
    end

    private def by_run(sorts) = runs(sorts.flat_map(&:kerned)).each

    private def runs(sorts) =
      # Chrome sets each run of a script apart, so no pair kerns across two
      # runs.
      ScriptRuns.new(sorts).each.flat_map { |script, run| kerned(script, run.map(&:glyph)) }

    private def kerned(script, glyphs) = @kerning.for(script).adjustments(glyphs)
  end
  private_constant :Compositor
end
