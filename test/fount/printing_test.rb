# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

require "test_helper"
require "pp"

class PrintingTest < Minitest::Test
  include Casting

  BOLD = Foundry.new(names: { 1 => "Proof Sans", 2 => "Bold" }, weight: 700)

  # The axes of a system font, whose weight the face's weight class gives.
  VARIABLE = Foundry.new(axes: [["wght", 1, 400, 1000], ["wdth", 30, 100, 150], ["GRAD", 400, 400, 1000]])

  def test_a_face_prints_its_family_style_and_weight = assert_equal "#<Fount::Face Proof Sans Bold, weight 700>", face(BOLD).inspect

  def test_a_font_prints_its_size_too = assert_equal "#<Fount::Font Proof Sans Bold, weight 700, at 24.0>", face(BOLD).at(24).inspect

  def test_a_variable_face_prints_its_other_settings_by_their_tags = assert_equal "#<Fount::Face Proof Sans Regular, weight 400, wdth 100.0, GRAD 400.0>", face(VARIABLE).inspect

  def test_a_variable_font_prints_its_other_settings_too = assert_equal "#<Fount::Font Proof Sans Regular, weight 400, wdth 100.0, GRAD 400.0, at 12.0>", face(VARIABLE).at(12).inspect

  def test_a_face_and_a_font_print_the_same_with_puts = both.each { assert_equal it.inspect, it.to_s }

  # irb prints with pp, which lists a Data object's members by itself.
  def test_a_face_and_a_font_print_the_same_in_irb = both.each { assert_equal "#{it.inspect}\n", PP.pp(it, +"") }

  def test_a_face_without_a_family_or_a_style_prints_the_rest = assert_equal "#<Fount::Face weight 400>", face(Foundry.new(names: {})).inspect

  def test_a_name_with_line_breaks_prints_on_one_line = assert_equal "#<Fount::Face Proof Sans Regular, weight 400>", face(Foundry.new(names: { 1 => "Proof\r\nSans", 2 => "Regular\u2028" })).inspect

  def test_a_tag_that_isnt_text_prints_beside_a_name_that_isnt_ascii = assert_equal "#<Fount::Face Épreuve Regular, weight 400, ?dth 1.0>", face(Foundry.new(names: { 1 => "Épreuve", 2 => "Regular" }, axes: [["\xFFdth".b, 0, 1, 2]])).inspect

  def test_a_face_whose_axes_cant_be_read_prints_the_rest = assert_equal "#<Fount::Face Proof Sans Bold, weight 700>", damaged("fvar" => [1, 0, 16, 2, 1, 20, 0, 0].pack("n8")).inspect

  def test_a_face_whose_names_cant_be_read_prints_nothing_of_them = assert_equal "#<Fount::Face weight 700>", damaged("name" => "\0").inspect

  def test_a_face_whose_file_is_gone_prints_without_an_error
    face = face(BOLD)
    FileUtils.rm(Dir.glob("#{@folder}/*"))

    assert_equal ["#<Fount::Face>", "#<Fount::Font at 24.0>"], [face.inspect, face.at(24).inspect]
  end

  def test_a_library_a_font_file_and_metrics_print_the_same_with_puts = others.each { assert_equal it.inspect, it.to_s }

  def test_a_library_a_font_file_and_metrics_print_the_same_in_irb = others.each { assert_equal "#{it.inspect}\n", PP.pp(it, +"") }

  def test_a_library_prints_the_folders_it_looks_in = assert_equal '#<Fount::Library "/fonts", "/more fonts">', Fount::Library.new(["/fonts", "/more fonts"]).inspect

  def test_a_library_without_folders_prints_its_class = assert_equal "#<Fount::Library>", Fount::Library.new([]).inspect

  def test_a_library_that_has_printed_hasnt_read_its_fonts
    library = Fount::Library.new([@folder])
    library.inspect
    cast(BOLD.cast)

    assert_equal 700, library.face("Proof Sans").weight
  end

  def test_a_font_file_prints_its_path = assert_equal '#<Fount::FontFile "/fonts/proof.ttf">', Fount::FontFile.new("/fonts/proof.ttf").inspect

  def test_a_faces_metrics_print_its_measures = assert_equal "#<Fount::Metrics units_per_em 1000, ascender 800, descender -200, line_gap 0, cap_height 700, x_height 500>", face.metrics.inspect

  def test_metrics_leave_out_a_measure_that_cant_be_read = assert_equal "#<Fount::Metrics units_per_em 1000, cap_height 700, x_height 500>", damaged("hhea" => "").metrics.inspect

  private def others = [Fount::Library.new([@folder]), Fount::FontFile.new("proof.ttf"), face.metrics]

  private def both = [face(BOLD), face(BOLD).at(24)]

  private def damaged(tables) = Fount::FontFile.new(cast(Foundry.sfnt(BOLD.tables.merge(tables), at: 0))).faces.first
end
