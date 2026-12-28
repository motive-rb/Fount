# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

require "test_helper"

# A letter can be written as one character, such as é, or as several, such as
# e and a combining accent. A face that has a glyph for the whole letter sets
# both with it.
class AccentsTest < Minitest::Test
  include Casting

  ACUTE = "\u0301"

  TRIANGLE = [[100, 0], [300, 0], [300, 200]].freeze

  SQUARE = [[100, 0], [500, 0], [500, 400], [100, 400]].freeze

  # e, é, and a combining acute accent, in an em of 1000, set at 100.
  ACCENTED = Foundry.new(glyphs: { "e" => 500, "é" => 520, ACUTE => 300, "V" => 580 }, drawings: { "e" => Drawing.of(TRIANGLE), "é" => Drawing.of(SQUARE), ACUTE => Drawing.of(TRIANGLE) })

  def test_a_letter_written_with_a_combining_accent_is_as_wide_as_the_whole_letter = assert_in_delta 52.0, font.width("e#{ACUTE}")

  def test_it_kerns_as_the_whole_letter_does = assert_in_delta 107.0, font(ACCENTED.with(kern: [{ "éV" => -30 }])).width("e#{ACUTE}V")

  def test_it_is_one_letter_whose_string_is_what_was_written = assert_equal ["V", "e#{ACUTE}", "V"], font.letters("Ve#{ACUTE}V").map(&:string)

  def test_the_letter_after_it_starts_where_the_whole_letter_ends = assert_equal [0.0, 52.0], font.letters("e#{ACUTE}V").map { it.x.round(9) }

  def test_it_has_the_path_of_the_whole_letter = assert_equal font.path("é"), font.path("e#{ACUTE}")

  def test_it_has_the_outline_of_the_whole_letter = assert_equal font.outline("é"), font.outline("e#{ACUTE}")

  def test_a_face_gives_it_the_outline_of_the_whole_letter = assert_equal face(ACCENTED).outline("é"), face(ACCENTED).outline("e#{ACUTE}")

  def test_a_string_in_another_encoding_is_set_the_same = assert_equal ["e#{ACUTE}"], font.letters("e#{ACUTE}".encode("UTF-16LE")).map(&:string)

  def test_a_format_character_after_it_stays_apart = assert_equal ["e#{ACUTE}", "\u200C"], font.letters("e#{ACUTE}\u200C").map(&:string)

  def test_without_a_glyph_for_the_whole_letter_its_parts_are_set_apart
    font = font(ACCENTED.with(glyphs: { "e" => 500, ACUTE => 300 }, drawings: {}))

    assert_equal ["e", ACUTE], font.letters("e#{ACUTE}").map(&:string)
    assert_in_delta 80.0, font.width("e#{ACUTE}")
  end

  def test_without_a_glyph_for_the_whole_letter_it_has_no_one_outline = assert_raises(ArgumentError) { font(ACCENTED.with(glyphs: { "e" => 500 }, drawings: {})).outline("e#{ACUTE}") }

  def test_a_letter_with_an_accent_that_no_one_character_has_is_set_in_parts = assert_equal ["e", ACUTE, "\u0302"], font.letters("e#{ACUTE}\u0302").map(&:string)

  def test_a_letter_with_more_accents_than_any_one_character_has_is_set_in_parts = assert_equal ["V", "e", *[ACUTE] * 9], font.letters("Ve#{ACUTE * 9}").map(&:string)

  def test_the_accents_of_a_letter_can_be_written_in_either_order
    font = font(Foundry.new(glyphs: { "ệ" => 500 }))

    ["e\u0302\u0323", "e\u0323\u0302", "ê\u0323", "ẹ\u0302"].each { assert_equal [it], font.letters(it).map(&:string) }
  end

  # A Hangul syllable can be written as its letters, each a character.
  def test_a_syllable_written_as_its_jamo_is_the_whole_syllable = assert_in_delta 90.0, font(Foundry.new(glyphs: { "한" => 900 })).width("\u1112\u1161\u11AB")

  # Normalization Form C writes the Devanagari qa as ka and a nukta, though
  # it has a character of its own.
  def test_a_letter_that_normalization_keeps_in_parts_is_the_whole_letter = assert_in_delta 70.0, font(Foundry.new(glyphs: { "\u0958" => 700 })).width("\u0915\u093C")

  def test_the_whole_letter_of_a_greek_letter_kerns_by_the_greek_kerning
    foundry = Foundry.new(glyphs: { "ά" => 600, "ν" => 500 }, gpos: Positioning.new(scripts: { "grek" => [0] }, lookups: [[GlyphPairs.new(pairs: { "άν" => -100 })]]))

    assert_in_delta 100.0, font(foundry).width("α#{ACUTE}ν")
  end

  private def font(foundry = ACCENTED) = face(foundry).at(100)
end
