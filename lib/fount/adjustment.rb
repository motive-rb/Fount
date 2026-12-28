# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Adjustment < Data.define(:first, :second, :whole)
    def self.of(first, second, whole) = new(first, second, whole).then { (it == NOTHING) ? NoAdjustment : it }

    def add(adjustments, index)
      adjustments[index] += first
      adjustments[index + 1] += second
      whole
    end

    NOTHING = new(ValueRecord::NONE, ValueRecord::NONE, false)
  end
  private_constant :Adjustment
end
