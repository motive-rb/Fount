# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class ValueFormat < Data.define(:flags)
    # The flags of a value record's horizontal and vertical placements, and
    # of its horizontal advance, which come in that order in the record.
    X_PLACEMENT = 0x0001

    Y_PLACEMENT = 0x0002

    ADVANCE = 0x0004

    # A value format has 8 flags, each for a field of 2 bytes.
    PAST_EVERY_FLAG = 0x0100

    def size = offset(PAST_EVERY_FLAG)

    def moves? = flags.positive?

    def record(bytes, at) = read(bytes.from(at))

    private def read(record) = ValueRecord.new(placement(record), field(record, ADVANCE))

    private def placement(record) = Displacement.new(field(record, X_PLACEMENT), field(record, Y_PLACEMENT))

    private def field(record, flag) = holds?(flag) ? record.int16_at(offset(flag)) : 0

    private def holds?(flag) = (flags & flag).positive?

    private def offset(flag) = 2 * before(flag).digits(2).count(1)

    private def before(flag) = flags & (flag - 1)
  end
  private_constant :ValueFormat
end
