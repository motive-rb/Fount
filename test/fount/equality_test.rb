# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

require "test_helper"

# Two faces are equal when they're the same face of the same file, and two
# fonts when their faces are and their sizes are the same number.
class EqualityTest < Minitest::Test
  include Casting

  def test_a_face_read_twice_is_one_face = assert_equal read, read

  def test_a_face_read_twice_is_one_hash_key = assert_equal 1, [read, read].uniq.size

  def test_a_library_and_a_font_file_give_equal_faces = assert_equal Fount::Library.new([@folder]).then { read && it.face("Proof Sans") }, read

  def test_each_face_of_a_collection_is_a_face_of_its_own = refute_equal(*Fount::FontFile.new(cast(Foundry.collection(Foundry.new, Foundry.new), name: "proof.ttc")).faces)

  def test_faces_of_two_files_alike_are_two_faces = refute_equal read("one.ttf"), read("two.ttf")

  def test_a_face_is_none_of_the_other_things = refute_equal read, "proof.ttf"

  def test_a_path_changed_after_its_faces_are_read_leaves_them_as_they_were
    path = cast(Foundry.new.cast)
    face = Fount::FontFile.new(path).faces.first
    path << ".gone"

    assert_equal read, face
    assert_in_delta 80.0, face.at(100).ascent
  end

  def test_fonts_of_one_face_and_size_are_equal = assert_equal read.at(100), read.at(100)

  def test_a_size_given_as_an_integer_or_a_float_is_one_hash_key = assert_equal 1, read.then { [it.at(100), it.at(100.0)] }.uniq.size

  def test_fonts_of_two_sizes_are_two_fonts = refute_equal read.at(100), read.at(101)

  def test_fonts_of_two_faces_are_two_fonts = refute_equal read("one.ttf").at(100), read("two.ttf").at(100)

  private def read(name = "proof.ttf") = Fount::FontFile.new(File.exist?(File.join(@folder, name)) ? File.join(@folder, name) : cast(Foundry.new.cast, name:)).faces.first
end
