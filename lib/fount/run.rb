# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Run < Data.define(:sorts, :kerning)
    def width(scale) = stops(scale).fetch(-1)

    def letters(scale) = moves(scale).map(&:letter)

    def placed(scale) = moves(scale).filter_map { it.placed(scale) }

    private def moves(scale) = stops(scale).each_cons(2).map.with_index { |stops, index| move(index, stops) }

    private def move(index, stops) = PenMove.new(sorts.fetch(index), kerning.fetch(index), stops)

    private def stops(scale)
      # Array#sum would compensate for rounding as it adds, which Core Text
      # doesn't.
      pen = 0.0
      [pen, *sorts.map.with_index { |sort, index| pen = sort.set(pen, kerning.fetch(index), scale) }]
    end
  end
  private_constant :Run
end
