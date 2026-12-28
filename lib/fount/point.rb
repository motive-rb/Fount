# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Point < Data.define(:x, :y, :on_curve)
    private :on_curve

    def on_curve? = on_curve
  end
end
