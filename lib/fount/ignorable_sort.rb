# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class IgnorableSort < Data.define(:cast)
    def set(pen, _kerning, _scale) = pen

    def string = cast.string.dup

    def kerned = []

    def kerning = ValueRecord::NONE

    def placed(_at) = nil
  end
  private_constant :IgnorableSort
end
