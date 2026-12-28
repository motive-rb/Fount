# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

require "test_helper"

# A caller can name these classes, and no other, so the gem can change the
# classes that only its own classes use.
class SurfaceTest < Minitest::Test
  include Casting

  PUBLIC = %i[Contour Curve Face Font FontFile Letter Library Line Malformed Metrics Outline Path Point Unsupported].freeze

  def test_a_caller_can_name_only_the_public_classes = assert_equal PUBLIC, Fount.constants.sort

  def test_a_class_only_the_gem_uses_cant_be_named = assert_raises(NameError) { Fount::Bytes }

  def test_a_font_file_lists_only_its_faces = refute_respond_to Fount::FontFile.new(cast(Foundry.new.cast)), :listings

  def test_a_face_is_read_only_from_its_font_file = refute_respond_to Fount::Face, :read

  def test_a_face_sets_text_only_in_a_font = refute_respond_to face, :run

  def test_a_faces_measures_in_design_units_have_no_rounding_for_a_size = refute_respond_to face.metrics, :line

  def test_a_faces_measures_in_design_units_have_no_size_to_round_for = refute Fount::Metrics.const_defined?(:FIXED)

  def test_a_face_is_made_only_from_a_font_file = refute_respond_to Fount::Face, :new

  def test_a_face_doesnt_give_the_tables_it_reads = refute_respond_to face, :tables

  def test_a_face_doesnt_give_what_sets_its_text = refute_respond_to face, :compositor

  def test_a_font_is_made_only_from_a_face = refute_respond_to Fount::Font, :new

  def test_a_fonts_measures_and_widths_are_its_alone = assert_empty %i[measures compositor letterforms].select { face.at(10).respond_to?(it) }

  def test_a_faces_measures_in_design_units_are_made_only_from_a_face = refute_respond_to Fount::Metrics, :new

  def test_a_font_file_gives_its_path_as_it_was_given
    path = Pathname("proof.ttf")

    assert_same path, Fount::FontFile.new(path).path
  end

  def test_a_font_file_has_nothing_else_to_say_of_itself = assert_empty %i[to_h deconstruct_keys].select { Fount::FontFile.new("proof.ttf").respond_to?(it) }

  def test_a_font_file_is_made_with_its_path_named_or_not = assert_equal Fount::FontFile.new("proof.ttf"), Fount::FontFile.new(path: "proof.ttf")

  def test_no_class_that_holds_a_font_file_lists_members = assert_empty [Fount::Font, Fount::Face, Fount::Metrics, Fount::FontFile].select { it.respond_to?(:members) }

  def test_nothing_that_holds_a_font_file_can_be_copied_with_other_members = assert_empty [face, face.at(10), face.metrics, Fount::FontFile.new("proof.ttf")].product(%i[members with]).select { |object, name| object.respond_to?(name) }

  def test_a_point_is_made_with_on_curve = assert_predicate Fount::Point.new(x: 1.0, y: 2.0, on_curve: true), :on_curve?

  def test_a_point_says_on_curve_in_to_h = assert_equal({ x: 1.0, y: 2.0, on_curve: false }, Fount::Point.new(1.0, 2.0, false).to_h)

  def test_a_point_matches_on_curve = assert_pattern { Fount::Point.new(1.0, 2.0, true) => { on_curve: true } }

  def test_a_point_is_asked_whether_it_is_on_the_curve_alone = refute_respond_to Fount::Point.new(1.0, 2.0, true), :on_curve
end
