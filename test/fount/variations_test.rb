# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

require "test_helper"

class VariationsTest < Minitest::Test
  include Casting

  # The axes of macOS's .SF NS Mono, and one with a setting below 0.
  VARIABLE = Foundry.new(axes: [["wght", 294.673095703125, 294.673095703125, 900], ["slnt", -10, -2.5, 0]])

  def test_a_variable_fonts_face_has_the_default_setting_of_each_axis = assert_equal({ "wght" => 294.673095703125, "slnt" => -2.5 }, face(VARIABLE).variations)

  def test_a_face_of_a_font_that_doesnt_vary_has_no_variations = assert_empty face.variations

  def test_an_axis_with_one_setting_doesnt_vary = assert_equal({ "wght" => 1000.0 }, face(Foundry.new(axes: [["opsz", 19, 19, 19], ["wght", 1, 1000, 1000]])).variations)

  def test_a_face_is_of_its_default_weight_whatever_weight_was_asked_for
    cast(VARIABLE.cast)

    assert_equal 294.673095703125, Fount::Library.new([@folder]).face("Proof Sans", weight: 700).variations["wght"]
  end

  def test_a_caller_may_change_the_variations_it_gets
    face = face(VARIABLE)
    face.variations.clear

    refute_empty face.variations
  end

  def test_axes_that_the_table_ends_before_are_malformed = assert_raises(Fount::Malformed) { Fount::FontFile.new(cast(Foundry.sfnt({ "fvar" => [1, 0, 16, 2, 1, 20, 0, 0].pack("n8") }, at: 0))).faces.first.variations }
end
