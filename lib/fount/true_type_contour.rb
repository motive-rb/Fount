# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class TrueTypeContour < Data.define(:points)
    def contour = Contour.new(points, PointRing.new(ring).segments)

    private def ring = complete.first.on_curve? ? complete : complete.rotate(-1)

    private def complete = pairs.flat_map { Neighbors.new(it).completed }

    private def pairs = [points.last, *points].each_cons(2).to_a
  end
  private_constant :TrueTypeContour
end
