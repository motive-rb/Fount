# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  module Sealed
    def self.define(*members) = Data.define(*members).tap { seal(it) }

    def self.seal(data)
      # A Data object lists its members and copies itself with others, which
      # would give a caller the private ones, and a broken copy.
      data.undef_method(:members, :with)
      data.singleton_class.undef_method(:members)
    end

    private_class_method :seal
  end
  private_constant :Sealed
end
