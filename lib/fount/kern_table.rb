# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class KernTable
    def self.of(bytes) = subtables(bytes).then { new(kerned(it), crossed(it)) }

    def self.kerned(subtables) = subtables.select(&:kerning?).map(&:pairs)

    def self.crossed(subtables) = CrossStream.new(subtables.select(&:crossing?).map(&:pairs))

    private_class_method :kerned, :crossed

    def self.subtables(bytes) =
      # OpenType's kerning table starts with a 16-bit version of 0, and
      # Apple's with a 32-bit version of 1.0.
      bytes.uint16_at(0).zero? ? OpenTypeKernSubtable.all(bytes) : AppleKernSubtable.all(bytes)

    attr_reader :sets, :cross_stream

    def initialize(sets, cross_stream = CrossStream.new([]))
      @sets = sets
      @cross_stream = cross_stream
      @kerning = {}
    end

    def adjustments(glyphs)
      shifts = cross_stream.shifts(glyphs)
      advances(glyphs).each_with_index.map { |advance, index| ValueRecord.kerned(advance, shifts.fetch(index)) }
    end

    private def advances(glyphs) =
      # The last glyph kerns with nothing after it.
      [*glyphs.each_cons(2).map { |pair| kerning(pair) }, 0]

    private def kerning(pair) = @kerning.fetch(pair) { @kerning[pair] = sets.sum { it.value(pair) } }
  end
  private_constant :KernTable
end
