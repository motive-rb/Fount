# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class Tables
    def self.read(source, offset) = new(source, offset, TableDirectory.read(source, offset))

    def initialize(source, offset, directory)
      @source = source
      @offset = offset
      @directory = directory
      @read = {}
    end

    def [](tag) = found(tag) || raise(Malformed, "#{@source.path} has no #{tag} table")

    def found(tag) = @read.fetch(tag) { @read[tag] = @directory.read(@source, tag) }

    def names = @source.names(self["name"])

    def place = [@source.path, @offset]

    def face = Face.__send__(:new, FiledFace.new(tables: self))

    def metrics = Metrics.__send__(:new, self)
  end
  private_constant :Tables
end
