# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class PenMove < Data.define(:from, :to)
    def letter(string) = Letter.new(string:, x: start, advance: to - start)

    private def start =
      # A letter's start and advance add up to where the pen is after it. For
      # some moves, such as from 3.8500000000000005 to 12.250000000000002, no
      # Float added to +from+ gives +to+, so the start moves by a bit there.
      reached? ? from : to - step

    private def reached? = from + step == to

    private def step = to - from
  end
  private_constant :PenMove
end
