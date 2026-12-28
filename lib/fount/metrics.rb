# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Metrics < Sealed.define(:tables)
    private_class_method :new, :[]
    private :tables

    include Printed
    include Readable

    def self.readable = %i[units_per_em ascender descender line_gap cap_height x_height]

    private_class_method :readable

    def units_per_em = header.units_per_em

    def ascender = lines.ascender

    def descender = lines.descender

    def line_gap = lines.line_gap

    def cap_height = LetterHeight.new(tables, os2_table&.cap_height || 0, "H").units

    def x_height = LetterHeight.new(tables, os2_table&.x_height || 0, "x").units

    private def header = Header.new(tables["head"])

    private def lines = HorizontalHeader.new(tables["hhea"])

    private def os2_table = tables.found("OS/2")&.then { OS2Table.new(it) }

    private def printed = readable.map { |measure| Printed.words { "#{measure} #{public_send(measure)}" } }
  end
end
