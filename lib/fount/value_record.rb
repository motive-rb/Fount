# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class ValueRecord < Data.define(:advance)
    def +(other) = ValueRecord.new(advance + other.advance)

    NONE = new(0)
  end
  private_constant :ValueRecord
end
