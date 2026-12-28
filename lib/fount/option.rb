# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Option < Data.define(:name, :values, :others)
    def initialize(name:, values:, others: []) = super

    def fetch(value) =
      # Not KeyError, which a caller rescues when a family isn't installed.
      values.fetch(value) { raise ArgumentError, "#{name}: takes #{listed}, and not #{value.inspect}" }

    private def listed
      *leading, last = words
      "#{leading.join(', ')}, or #{last}"
    end

    private def words = others + values.keys.map(&:inspect)
  end
  private_constant :Option
end
