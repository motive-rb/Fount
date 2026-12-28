# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class VariationTable < Data.define(:bytes)
    NO_AXES = Bytes.of("\0" * 16)

    def self.of(tables) = new(tables.found("fvar") || NO_AXES)

    def defaults = axes.select(&:varies?).to_h { [it.tag, it.default] }

    private def axes = Array.new(count) { axis(stride * it) }

    private def axis(at) = VariationAxis.new(bytes.table(4).from(at))

    private def count = bytes.uint16_at(8)

    private def stride = bytes.uint16_at(10)
  end
  private_constant :VariationTable
end
