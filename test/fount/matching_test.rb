# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

require "test_helper"

# What to_h and pattern matching give of the objects that hold font tables.
class MatchingTest < Minitest::Test
  include Casting

  BOLD = Foundry.new(names: { 1 => "Proof Sans", 2 => "Bold" }, weight: 700, line_gap: 90)

  def test_a_fonts_hash_is_its_measures = assert_equal({ em: 100.0, ascent: 80.000305176, descent: 19.999694824, line_gap: 8.999633789, cap_height: 70.0, x_height: 50.0 }, face(BOLD).at(100).to_h { |name, measure| [name, measure.round(9)] })

  def test_a_faces_hash_is_what_tells_it_from_another = assert_equal({ family: "Proof Sans", style: "Bold", weight: 700, width: :normal, italic: false, variations: {} }, face(BOLD).to_h)

  def test_a_faces_metrics_hash_is_its_measures = assert_equal({ units_per_em: 1000, ascender: 800, descender: -200, line_gap: 90, cap_height: 700, x_height: 500 }, face(BOLD).metrics.to_h)

  def test_a_font_files_hash_has_nothing_private = assert_empty Fount::FontFile.new("proof.ttf").to_h

  def test_a_face_matches_by_what_tells_it_from_another = assert_pattern { face(BOLD) => { family: "Proof Sans", italic: false } }

  def test_a_font_matches_by_its_measures = assert_pattern { face(BOLD).at(100) => { em: 100.0, cap_height: 70.0 } }

  def test_a_match_gets_only_what_it_asks_for = assert_equal({ weight: 700 }, face(BOLD).deconstruct_keys([:weight, :tables]))

  def test_a_match_reads_only_what_it_asks_for = assert_pattern { Fount::FontFile.new(cast(Foundry.sfnt(BOLD.tables.merge("name" => "\0"), at: 0))).faces.first => { weight: 700 } }

  def test_nothing_private_matches = private_keys.each { |matched, key| assert_empty matched.deconstruct_keys([key]), key }

  private def private_keys = [face(BOLD), face(BOLD).at(100), face(BOLD).metrics].product(%i[tables compositor letterforms measures])
end
