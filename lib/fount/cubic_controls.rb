# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  module CubicControls
    def self.of(curve) = curve.controls.then { it.one? ? raised(curve, it.first) : [it.fetch(0), it.fetch(1)] }

    # The cubic curve of a quadratic one's shape has its control points two
    # thirds of the way from each end to the quadratic one.
    def self.raised(curve, control) = [toward(curve.from, control), toward(curve.to, control)]

    def self.toward(point, control) = Point.new(between(point.x, control.x), between(point.y, control.y), false)

    def self.between(from, to) = from + ((to - from) * 2 / 3)

    private_class_method :raised, :toward, :between
  end
  private_constant :CubicControls
end
