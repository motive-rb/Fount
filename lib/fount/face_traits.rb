# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class FaceTraits
    def initialize(width: :normal, weight: 400, style: :normal)
      # CSS Fonts 4 narrows a family by width, then by style, and only then
      # by weight. Each order is made at once, so that a value it doesn't take
      # is refused even when the family isn't there.
      @orders = [WidthOrder.of(width), StyleOrder.of(style), WeightOrder.new(weight)]
    end

    def closest(listings) = @orders.reduce(listings) { |remaining, order| order.closest(remaining) }
  end
  private_constant :FaceTraits
end
