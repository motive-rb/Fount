# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Font < Sealed.define(:filed, :em)
    private_class_method :new, :[]
    private :filed

    include Printed
    include Readable

    def self.readable = %i[em ascent descent line_gap cap_height x_height]

    private_class_method :readable

    def ascent = measures.ascent

    def descent = measures.descent

    def line_gap = measures.line_gap

    def cap_height = measures.cap_height

    def x_height = measures.x_height

    def width(text) = run(text).width(scale)

    def letters(text) = run(text).letters(scale)

    def path(text) = letterforms.path(run(text).placed(scale), scale)

    def outline(character) = letterforms.outline(character, scale)

    private def run(text) = filed.compositor.run(text)

    private def scale = measures.scale

    private def measures = filed.measures(em)

    private def letterforms = filed.letterforms

    private def printed = [*Caption.new(filed.tables).parts, "at #{em}"]
  end
end
