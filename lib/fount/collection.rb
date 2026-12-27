# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Collection < Data.define(:source, :header)
    TAG = "ttcf"

    def self.of(source) = new(source, source.read(0, 12))

    def offsets = collection? ? listed : [0]

    private def listed = offsets_in(list)

    private def offsets_in(list) = Array.new(count) { list.uint32_at(4 * it) }

    private def list = source.read(12, 4 * count)

    private def collection? = header.tag(0) == TAG

    private def count = header.uint32_at(8)
  end
  private_constant :Collection
end
