# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

require "test_helper"

# A character that Unicode says to ignore, one with
# Default_Ignorable_Code_Point, such as a soft hyphen, takes no room and draws
# nothing, whether or not the face has a glyph for it.
class IgnorableTest < Minitest::Test
  include Casting

  HYPHEN = "\u00AD"

  SELECTOR = "\uFE0F"

  TRIANGLE = [[100, 0], [300, 0], [300, 200]].freeze

  # A, V, é, and a soft hyphen, in an em of 1000, set at 100, with A and V
  # kerned.
  FACE = Foundry.new(glyphs: { "A" => 600, "V" => 580, "é" => 520, HYPHEN => 333 }, kern: [{ "AV" => -30 }], drawings: { "A" => Drawing.of(TRIANGLE), "V" => Drawing.of(TRIANGLE), HYPHEN => Drawing.of(TRIANGLE), nil => Drawing.of(TRIANGLE) })

  def test_the_letters_on_either_side_are_kerned_as_though_it_werent_there = assert_equal font.width("AV"), font.width("A#{HYPHEN}V")

  def test_several_in_a_row_leave_the_letters_around_them_kerned = assert_equal font.width("AV"), font.width("A\u200B\u200C\u200D\u2060V")

  def test_each_has_a_letter_with_no_advance = assert_equal [["A", 57.0], [HYPHEN, 0.0], ["V", 58.0]], font.letters("A#{HYPHEN}V").map { [it.string, it.advance.round(9)] }

  def test_its_letter_starts_where_the_next_one_does = assert_equal [0.0, 57.0, 57.0], font.letters("A#{HYPHEN}V").map { it.x.round(9) }

  def test_a_string_of_them_alone_has_no_width = assert_equal 0.0, font.width("#{HYPHEN}#{SELECTOR}")

  def test_it_is_not_drawn = assert_equal font.path("AV"), font.path("#{HYPHEN}A#{HYPHEN}V")

  def test_its_outline_is_empty = assert_empty font.outline(HYPHEN).contours

  def test_a_face_gives_it_an_empty_outline_though_it_has_no_glyph_for_it = assert_empty face(FACE).outline(SELECTOR).contours

  def test_a_variation_selector_after_an_accent_leaves_the_letter_whole = assert_equal ["é", SELECTOR], font.letters("e\u0301#{SELECTOR}").map(&:string).map { it.unicode_normalize(:nfc) }

  def font = face(FACE).at(100)
end
