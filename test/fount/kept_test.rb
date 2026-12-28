# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

require "test_helper"

# A program can measure text for hours, and each letter and each pair of them
# that it hasn't measured before is one more to keep.
class KeptTest < Minitest::Test
  def setup = @found = []

  def test_a_value_is_found_once
    kept = kept(2)

    assert_equal %w[1 2 1 2], [1, 2, 1, 2].map { kept[it] }
    assert_equal [1, 2], @found
  end

  def test_it_never_keeps_more_values_than_it_has_room_for
    kept = kept(3)

    assert_operator (1..100).map { kept[it] && kept.size }.max, :<=, 3
  end

  def test_a_value_that_was_dropped_is_found_again
    kept = kept(2)

    assert_equal %w[1 2 3 1], [1, 2, 3, 1].map { kept[it] }
  end

  def test_pairs_of_glyphs_with_any_numbers_are_kept_apart
    pairs = Fount.const_get(:KeptPairs).new { @found << it }
    pairs.among([1, 0, 65_536, 1, 0])

    assert_equal [[1, 0], [0, 65_536], [65_536, 1]], @found
  end

  private def kept(room) = Fount.const_get(:Kept).up_to(room) { |key| key.to_s.tap { @found << key } }
end
