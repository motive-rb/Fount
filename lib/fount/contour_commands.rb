# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class ContourCommands < Data.define(:segments)
    def to_a = [Command.move(start), *drawn.map { Command.of(it) }, [:close]]

    private def start = segments.first.from

    private def drawn =
      # Closing a contour draws the straight line back to its start.
      closed_by_line? ? segments[...-1].to_a : segments

    private def closed_by_line? = closing.is_a?(Line) && closing.to == start

    private def closing = segments.last
  end
  private_constant :ContourCommands
end
