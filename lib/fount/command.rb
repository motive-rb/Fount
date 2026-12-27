# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  module Command
    def self.of(segment) = segment.is_a?(Line) ? line(segment.to) : curve(segment)

    def self.curve(curve) = CubicControls.of(curve).then { |first, second| cubic(first, second, curve.to) }

    def self.move(to) = [:move, to.x, to.y]

    def self.line(to) = [:line, to.x, to.y]

    def self.cubic(first, second, to) = [:cubic, first.x, first.y, second.x, second.y, to.x, to.y]

    private_class_method :curve, :line, :cubic
  end
  private_constant :Command
end
