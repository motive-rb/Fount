# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Face < Data.define(:tables, :compositor)
    private_class_method :new, :[]
    private :tables, :compositor

    include Printed
    include Readable

    def self.readable = %i[family style weight width italic variations]

    private_class_method :readable

    def at(size) = Font.__send__(:new, Measures.new(metrics, size), compositor, letterforms)

    def outline(character) = letterforms.outline(character, 1.0)

    def metrics = tables.metrics

    def family = names.family.dup

    def style = names.style.dup

    def families = names.families.map(&:dup)

    def family?(name) = names.family?(name)

    def weight = identity.weight

    def width = WidthOrder.keyword(identity.width)

    def italic? = identity.italic?

    def variations = VariationTable.of(tables).defaults

    private def letterforms = Letterforms.new(tables)

    private def identity = Identity.new(tables)

    private def names = identity.names

    private def printed = Caption.new(tables).parts
  end
end
