# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Font < Data.define(:measures, :compositor, :letterforms)
    private_class_method :new, :[]
    private :measures, :compositor, :letterforms

    include Printed
    include Readable

    def self.readable = %i[em ascent descent line_gap cap_height x_height]

    private_class_method :readable

    def em = measures.em

    def ascent = measures.ascent

    def descent = measures.descent

    def line_gap = measures.line_gap

    def cap_height = measures.cap_height

    def x_height = measures.x_height

    def width(text) = run(text).width(scale)

    def letters(text) = run(text).letters(scale)

    def path(text) = letterforms.path(run(text).placed(scale), scale)

    def outline(character) = letterforms.outline(character, scale)

    private def run(text) = compositor.run(text)

    private def scale = measures.scale

    private def printed = [*Caption.new(letterforms.tables).parts, "at #{em}"]
  end
end
