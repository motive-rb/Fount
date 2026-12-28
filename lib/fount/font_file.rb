# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class FontFile < Sealed.define(:path)
    # It has its path, and nothing else to say about itself.
    undef_method :to_h, :deconstruct_keys

    include Printed

    def faces =
      # A face is told apart by this path, so it keeps a copy that the caller
      # can't change.
      FaceSet.of(Source.new(-File.path(path))).faces

    private def printed = [Printed.words { path.to_s.inspect }]
  end
end
