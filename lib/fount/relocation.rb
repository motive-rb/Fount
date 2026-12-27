# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Relocation < Data.define(:transform)
    def segments(segments) = segments.map { segment(it) }

    private def segment(segment) = segment.is_a?(Line) ? line(segment) : curve(segment)

    private def line(line) = Line.new(point(line.from), point(line.to))

    private def curve(curve) = Curve.new(point(curve.from), controls(curve), point(curve.to))

    private def controls(curve) = curve.controls.map { point(it) }

    private def point(point) = transform.point(point)
  end
  private_constant :Relocation
end
