# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class FontFile < Data.define(:path)
    private :path

    include Printed
    include Readable

    def self.readable = []

    private_class_method :readable

    def faces = FaceSet.of(Source.new(path)).faces

    private def printed = [Printed.words { path.to_s.inspect }]
  end
end
