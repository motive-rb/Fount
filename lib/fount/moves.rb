# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Moves < Data.define(:operands)
    include PathOperands

    def across = Displacement.across(operand(-1))

    def up = Displacement.up(operand(-1))

    def both_ways = Displacement.new(operand(-2), operand(-1))
  end
  private_constant :Moves
end
