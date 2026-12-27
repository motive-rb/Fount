# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Path < Data.define(:commands)
    def initialize(commands:)
      commands = commands.map { it.dup.freeze }.freeze
      super
    end
  end
end
