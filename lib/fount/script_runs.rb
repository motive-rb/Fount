# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class ScriptRuns < Data.define(:sorts)
    def each
      # A character of no script takes the script of the one before it, or
      # at the start of the text, of the first that has one.
      script = first
      sorts.chunk { script = it.script || script }
    end

    private def first = sorts.find(&:script)&.script || Script::DEFAULT
  end
  private_constant :ScriptRuns
end
