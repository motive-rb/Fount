# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Run < Data.define(:sorts)
    def self.of(cast, advances, kerning) = new(cast.each_with_index.map { |letter, index| Sort.new(letter, advances.fetch(index), kerning.fetch(index)) })

    def width(scale) =
      # Array#sum would compensate for rounding as it adds, which Core Text
      # doesn't.
      sorts.reduce(0.0) { |pen, sort| sort.set(pen, scale) }

    def letters(scale) = moves(scale).map(&:letter)

    def placed(scale) = moves(scale).map { it.placed(scale) }

    private def moves(scale)
      pen = 0.0
      sorts.map { |sort| sort.move(pen, scale).tap { pen = it.to } }
    end
  end
  private_constant :Run
end
