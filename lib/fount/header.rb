# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Header < Data.define(:bytes)
    def units_per_em = bytes.uint16_at(18)

    def italic? = (bytes.uint16_at(44) & ITALIC).positive?

    def weight =
      # Whether a face without an OS/2 table, as Apple's Courier is, is bold
      # is in macStyle alone.
      (bytes.uint16_at(44) & BOLD).positive? ? 700 : 400

    BOLD = 0x0001

    def long_offsets? = bytes.int16_at(50) == 1

    ITALIC = 0x0002
  end
  private_constant :Header
end
