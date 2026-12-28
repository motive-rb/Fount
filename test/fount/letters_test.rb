# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

require "test_helper"

class LettersTest < Minitest::Test
  include Casting

  # A, V, T, o, and a space, in an em of 1000.
  LETTERS = Foundry.new(glyphs: { "A" => 600, "V" => 580, "T" => 560, "o" => 520, " " => 250 })

  KERNED = LETTERS.with(kern: [{ "AV" => -30 }])

  def test_there_is_one_entry_for_each_character_spaces_included = assert_equal ["A", " ", "V", " "], font.letters("A V ").map(&:string)

  def test_a_caller_may_change_the_string_of_a_letter
    font = font(LETTERS)
    font.letters("A").first.string << "!"

    assert_equal ["A"], font.letters("A").map(&:string)
  end

  def test_an_empty_string_has_no_letters = assert_empty font.letters("")

  def test_the_first_letter_starts_at_0 = assert_equal 0.0, font.letters("AV").first.x

  def test_each_letter_starts_where_the_pen_is_kerning_included = assert_equal [0.0, 57.0, 115.0], font.letters("AVT").map { it.x.round(9) }

  def test_each_letter_moves_the_pen_by_its_advance_and_kerning = assert_equal [57.0, 58.0, 56.0], font.letters("AVT").map { it.advance.round(9) }

  # A font file can record a pair's kerning for its second letter, which
  # moves what follows that letter, and leaves the letter where it was.
  def test_kerning_given_to_the_second_letter_of_a_pair_counts
    letters = face(LETTERS.with(gpos: kerning_second(-100))).at(100).letters("AVT")

    assert_equal [[0.0, 60.0], [60.0, 48.0], [108.0, 56.0]], letters.map { [it.x.round(9), it.advance.round(9)] }
  end

  # Here the pen is at 3.8500000000000005 before the V and at
  # 12.250000000000002 after it, and no Float added to the first gives the
  # second.
  def test_each_letter_starts_where_the_last_one_ended_to_the_last_bit
    a, v = face(Foundry.new(glyphs: { "A" => 220, "V" => 500 }, gpos: kerning_second(-20))).at(17.5).letters("AV")

    assert_equal a.x + a.advance, v.x
  end

  def test_the_last_letter_ends_at_the_width_as_closely_as_floats_add_up
    font = face(Foundry.new(glyphs: { "A" => 220, "V" => 500 }, gpos: kerning_second(-20))).at(17.5)
    last = font.letters("AV").last

    assert_in_delta font.width("AV"), last.x + last.advance, font.width("AV") * Float::EPSILON
  end

  def test_a_character_the_face_lacks_has_the_missing_glyphs_advance = assert_equal [["A", 0.0, 60.0], ["Z", 60.0, 50.0]], font(LETTERS).letters("AZ").map { [it.string, it.x.round(9), it.advance.round(9)] }

  def test_a_string_in_another_encoding_gives_letters_in_utf_8 = assert_equal %w[A V], font.letters("AV".encode("UTF-16")).map(&:string)

  private def font(foundry = KERNED) = face(foundry).at(100)

  private def kerning_second(units) = Positioning.new(lookups: [[GlyphPairs.new(pairs: { "AV" => [[0], [units]] }, formats: [4, 4])]])
end
