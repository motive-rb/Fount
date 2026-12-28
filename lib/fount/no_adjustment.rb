# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  module NoAdjustment
    def self.add(_adjustments, _index) = false
  end
  private_constant :NoAdjustment
end
