# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  module Readable
    ASKED_BY = { italic: :italic? }.freeze

    def to_h(&block)
      values = deconstruct_keys(nil)
      block ? values.to_h(&block) : values
    end

    def deconstruct_keys(keys) =
      # Each is read only when asked for, since a damaged font file can have
      # some of them and not others.
      (keys ? readable & keys : readable).to_h { [it, public_send(ASKED_BY.fetch(it, it))] }

    private def readable = self.class.__send__(:readable)
  end
  private_constant :Readable
end
