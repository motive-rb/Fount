# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

require "test_helper"

# The outline of a string, as commands with y going down.
class PathTest < Minitest::Test
  include Casting

  # A triangle that stands on the baseline.
  TRIANGLE = [[100, 0], [300, 0], [300, 200]].freeze

  # A, V, and a space, in an em of 1000, set at 1000, so a unit is 1.
  LETTERS = Foundry.new(glyphs: { "A" => 600, "V" => 580, " " => 250 }, drawings: { "A" => Drawing.of(TRIANGLE), "V" => Drawing.of(TRIANGLE) })

  def test_a_path_has_the_commands_of_each_contour_from_a_move_to_a_close = assert_equal triangle(0), path("A").commands

  def test_each_letter_is_drawn_where_it_starts = assert_equal triangle(0) + triangle(600), path("AV").commands

  def test_kerning_moves_the_letters_after_a_pair = assert_equal triangle(0) + triangle(570), path("AV", LETTERS.with(kern: [{ "AV" => -30 }])).commands

  # A value record can shift where a glyph is drawn, across or up, without
  # moving the pen.
  def test_a_pair_can_shift_where_its_first_letter_is_drawn = assert_equal triangle(100, -50) + triangle(600), path("AV", shifted([[100, 50, 0], []], [7, 0])).commands

  def test_a_pair_can_shift_where_its_second_letter_is_drawn = assert_equal triangle(0) + triangle(700, -50), path("AV", shifted([[], [100, 50, 0]], [0, 7])).commands

  def test_a_shift_across_alone = assert_equal triangle(100) + triangle(600), path("AV", shifted([[100], []], [1, 0])).commands

  def test_a_shift_up_alone = assert_equal triangle(0, -50) + triangle(600), path("AV", shifted([[50], []], [2, 0])).commands

  def test_the_shifts_of_each_lookup_add_up
    lookups = [[GlyphPairs.new(pairs: { "AV" => [[100, 50], []] }, formats: [3, 0])], [GlyphPairs.new(pairs: { "AV" => [[10, 5], []] }, formats: [3, 0])]]

    assert_equal triangle(110, -55) + triangle(600), path("AV", LETTERS.with(gpos: Positioning.new(features: [["kern", [0, 1]]], lookups:))).commands
  end

  def test_a_shift_leaves_where_letters_start_as_it_was = assert_equal [0.0, 600.0], face(shifted([[100, 50, 0], []], [7, 0])).at(1000).letters("AV").map(&:x)

  # A cross-stream subtable of a kerning table shifts what follows a pair up
  # or down, and each shift adds to those before it.
  { open_type: 0x05, apple: 0x40 }.each do |layout, cross_stream|
    define_method(:"test_#{layout}_cross_stream_kerning_shifts_what_follows_a_pair_until_reset") do
      foundry = LETTERS.with(kern: [[cross_stream, { "AV" => 70, "VA" => -30, "VV" => -32_768 }]], kern_layout: layout)

      assert_equal triangle(0) + triangle(600, -70) + triangle(1180, -40) + triangle(1780, -110) + triangle(2360), path("AVAVV", foundry).commands
    end
  end

  def test_each_cross_stream_subtable_adds_its_shift = assert_equal triangle(0) + triangle(600, -90), path("AV", LETTERS.with(kern: [[0x05, { "AV" => 70 }], [0x05, { "AV" => 20 }]])).commands

  { "a minimum" => [:open_type, 0x07], "a vertical" => [:open_type, 0x04], "a variation of apples" => [:apple, 0x60] }.each do |name, (layout, coverage)|
    define_method(:"test_#{name.tr(' ', '_')}_subtable_shifts_nothing") { assert_equal triangle(0) + triangle(600), path("AV", LETTERS.with(kern: [[coverage, { "AV" => 70 }]], kern_layout: layout)).commands }
  end

  def test_a_face_whose_positioning_kerns_takes_no_shift_from_its_kerning_table = assert_equal triangle(0) + triangle(570), path("AV", LETTERS.with(gpos: Positioning.new(lookups: [[GlyphPairs.new(pairs: { "AV" => -30 })]]), kern: [[0x05, { "AV" => 70 }]])).commands

  def test_a_path_is_at_the_fonts_size = assert_equal [:move, 10.0, 0.0], face(LETTERS).at(100).path("A").commands.first

  def test_y_goes_down_so_what_stands_on_the_baseline_has_a_negative_y = assert_equal([0.0, -200.0], path("A").commands.filter_map { it[2] }.uniq.sort.reverse)

  def test_a_quadratic_curve_becomes_the_cubic_curve_of_the_same_shape
    cubic = path("A", drawn(Drawing.of([[0, 0], [60, 90, :off], [120, 0]]))).commands.fetch(1)

    assert_equal :cubic, cubic.first
    assert_equal [40.0, -60.0, 80.0, -60.0, 120.0, 0.0], cubic.drop(1).map { it.round(9) }
  end

  def test_a_cubic_curve_keeps_its_control_points
    compact = CompactFont.new(charstrings: { "A" => [0, 0, :rmoveto, 10, 90, 100, 0, 10, -90, :rrcurveto, :endchar] })

    assert_equal [[:move, 0.0, 0.0], [:cubic, 10.0, -90.0, 110.0, -90.0, 120.0, 0.0], [:close]], path("A", Foundry.new(glyphs: { "A" => 600 }, compact:)).commands
  end

  def test_a_curve_back_to_the_start_of_its_contour_is_kept
    compact = CompactFont.new(charstrings: { "A" => [0, 0, :rmoveto, 100, 0, :rlineto, 0, 90, -100, 0, 0, -90, :rrcurveto, :endchar] })

    assert_equal %i[move line cubic close], path("A", Foundry.new(glyphs: { "A" => 600 }, compact:)).commands.map(&:first)
  end

  def test_a_contour_of_one_point_is_a_move_and_a_close = assert_equal [[:move, 50.0, -60.0], [:close]], path("A", drawn(Drawing.of([[50, 60]]))).commands

  def test_a_space_has_no_commands = assert_empty path(" ").commands

  def test_an_empty_string_has_no_commands = assert_empty path("").commands

  def test_a_character_the_face_lacks_has_the_missing_glyphs_outline = assert_equal triangle(0), path("Z", Foundry.new(drawings: { nil => Drawing.of(TRIANGLE) })).commands

  def test_a_string_in_another_encoding_has_the_same_path = assert_equal path("AV"), path("AV".encode("UTF-16LE"))

  def test_the_same_string_has_an_equal_path = assert_equal path("AVA"), path("AVA")

  def test_a_path_and_its_commands_are_frozen
    path = path("AV")

    [path, path.commands, *path.commands].each { assert_predicate it, :frozen? }
  end

  def test_a_path_keeps_its_commands_when_the_array_it_is_made_from_changes
    commands = [[:move, 0.0, 0.0]]
    path = Fount::Path.new(commands)
    commands.first << 1.0
    commands.clear

    assert_equal [[:move, 0.0, 0.0]], path.commands
  end

  def test_a_face_whose_outlines_fount_cant_read_is_unsupported = assert_raises(Fount::Unsupported) { face(Foundry.new(glyphs: { " " => 250 })).at(10).path(" ") }

  def test_an_outline_that_cant_be_followed_is_malformed = assert_raises(Fount::Malformed) { path("A", drawn([1, 0].pack("s>2"))) }

  private def path(text, foundry = LETTERS) = face(foundry).at(1000).path(text)

  private def drawn(drawing) = Foundry.new(glyphs: { "A" => 600 }, drawings: { "A" => drawing })

  # A face whose kern feature gives A and V +values+ in the value formats
  # +formats+.
  private def shifted(values, formats) = LETTERS.with(gpos: Positioning.new(lookups: [[GlyphPairs.new(pairs: { "AV" => values }, formats:)]]))

  # The commands of TRIANGLE moved +x+ to the right and +y+ down.
  private def triangle(x, y = 0.0) = [[:move, x + 100.0, y], [:line, x + 300.0, y], [:line, x + 300.0, y - 200.0], [:close]]
end
