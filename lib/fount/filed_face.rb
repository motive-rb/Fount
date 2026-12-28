# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class FiledFace < Data.define(:place)
    attr_reader :tables, :compositor

    def initialize(tables:)
      @tables = tables
      @compositor = Compositor.new(tables)
      super(place: tables.place)
    end

    def letterforms = Letterforms.new(tables)

    def measures(size) = Measures.new(tables.metrics, size)
  end
  private_constant :FiledFace
end
