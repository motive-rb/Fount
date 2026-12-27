# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  module CompositionExclusions
    # The characters that CompositionExclusions.txt of the Unicode Character
    # Database keeps Normalization Form C from composing. Unicode's stability
    # policy keeps the list as it is.
    CODES = [
      0x0958..0x095F,
      0x09DC..0x09DD,
      0x09DF..0x09DF,
      0x0A33..0x0A33,
      0x0A36..0x0A36,
      0x0A59..0x0A5B,
      0x0A5E..0x0A5E,
      0x0B5C..0x0B5D,
      0x0F43..0x0F43,
      0x0F4D..0x0F4D,
      0x0F52..0x0F52,
      0x0F57..0x0F57,
      0x0F5C..0x0F5C,
      0x0F69..0x0F69,
      0x0F76..0x0F76,
      0x0F78..0x0F78,
      0x0F93..0x0F93,
      0x0F9D..0x0F9D,
      0x0FA2..0x0FA2,
      0x0FA7..0x0FA7,
      0x0FAC..0x0FAC,
      0x0FB9..0x0FB9,
      0x2ADC..0x2ADC,
      0xFB1D..0xFB1D,
      0xFB1F..0xFB1F,
      0xFB2A..0xFB36,
      0xFB38..0xFB3C,
      0xFB3E..0xFB3E,
      0xFB40..0xFB41,
      0xFB43..0xFB44,
      0xFB46..0xFB4E,
      0x1D15E..0x1D164,
      0x1D1BB..0x1D1C0,
    ].flat_map(&:to_a).freeze

    # Each of them, by the characters of its parts.
    BY_PARTS = CODES.to_h { [it.chr(Encoding::UTF_8).unicode_normalize(:nfd), it.chr(Encoding::UTF_8)] }.freeze
  end
  private_constant :CompositionExclusions
end
