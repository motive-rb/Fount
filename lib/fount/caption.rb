# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Caption < Data.define(:tables)
    def parts = [name, weight, settings].reject(&:empty?)

    private def name = [family, style].reject(&:empty?).join(" ")

    private def family = Printed.words { names.family }

    private def style = Printed.words { names.style }

    private def weight = Printed.words { "weight #{identity.weight}" }

    private def settings = Printed.words { others.map { |tag, setting| "#{tag} #{setting}" }.join(", ") }

    # The weight is printed already, so its axis isn't.
    private def others = VariationTable.of(tables).defaults.except("wght")

    private def names = identity.names

    private def identity = Identity.new(tables)
  end
  private_constant :Caption
end
