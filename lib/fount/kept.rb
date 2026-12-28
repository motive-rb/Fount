# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  module Kept
    def self.up_to(room) =
      # A Hash calls its block only for a key it lacks, so finding a kept value
      # takes one call in C. Emptying a full Hash takes less than keeping track
      # of which value was used last, and what is still in use soon comes back.
      Hash.new do |kept, key|
        kept.clear if kept.size >= room
        kept[key] = yield(key)
      end
  end
  private_constant :Kept
end
