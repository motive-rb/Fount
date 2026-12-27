# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  module Script
    TAGS = {
      "latn" => /\p{Latin}/,
      "grek" => /\p{Greek}/,
      "cyrl" => /\p{Cyrillic}/,
      "armn" => /\p{Armenian}/,
      "geor" => /\p{Georgian}/,
      "kana" => /[\p{Hiragana}\p{Katakana}]/,
      "hani" => /\p{Han}/,
      "hang" => /\p{Hangul}/,
    }.freeze

    COMMON = /[\p{Common}\p{Inherited}]/

    DEFAULT = "DFLT"

    def self.each(text) = filled(forward(text.encode(Encoding::UTF_8).each_char.map { of(it) }))

    def self.filled(scripts) =
      # A character of no script takes the script of the one before it, or
      # at the start of the text, of the first that has one.
      (scripts.compact.first || DEFAULT).then { |first| scripts.map { it || first } }

    def self.forward(scripts) = scripts.each_with_object([]) { |script, filled| filled << (script || filled.last) }

    def self.of(char) = COMMON.match?(char) ? nil : tag(char)

    def self.tag(char) = TAGS.find { |_, pattern| pattern.match?(char) }&.first || DEFAULT
  end
  private_constant :Script
end
