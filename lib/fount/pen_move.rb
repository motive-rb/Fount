# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class PenMove < Data.define(:from, :to)
    def letter(string) = Letter.new(string:, x: from, advance: to - from)
  end
  private_constant :PenMove
end
