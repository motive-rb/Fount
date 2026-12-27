# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class RunLimit
    DEPTH = 10
    LENGTH = 65_535

    TOTAL = 2 * LENGTH

    def initialize
      @left = TOTAL
      @depth = -1
    end

    def run(code)
      spend(code)
      @depth += 1
      raise Malformed, "a glyph's subroutines nest more than #{DEPTH} deep" if @depth > DEPTH

      yield code
      @depth -= 1
    end

    private def spend(code)
      length = code.bytesize
      raise Malformed, "a charstring or a subroutine is longer than #{LENGTH} bytes" if length > LENGTH

      @left -= length
      raise Malformed, "a glyph's program runs more than #{TOTAL} bytes" if @left.negative?
    end
  end
  private_constant :RunLimit
end
