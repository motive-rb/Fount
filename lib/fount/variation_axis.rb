# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class VariationAxis < Data.define(:bytes)
    def tag = bytes.tag(0)

    def default = setting(8)

    def varies? =
      # macOS's italic .SF Compact has an axis of optical size that goes
      # from 19 to 19.
      setting(4) < setting(12)

    private def setting(at) =
      # A signed 32-bit number, whose last 16 bits are its fraction.
      bytes.int16_at(at) + fraction(at + 2)

    private def fraction(at) = bytes.uint16_at(at) / 65_536.0
  end
  private_constant :VariationAxis
end
