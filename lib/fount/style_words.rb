# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class StyleWords < Data.define(:weight, :italic)
    WEIGHTS = { "thin" => 100, "extralight" => 200, "ultralight" => 200, "light" => 300, "medium" => 500, "semibold" => 600, "demibold" => 600, "bold" => 700, "extrabold" => 800, "ultrabold" => 800, "black" => 900, "heavy" => 900 }.freeze

    WEIGHT = /(?<!\p{L})(?:(?:extra|ultra)[ -]?(?:light|bold)|(?:semi|demi)[ -]?bold|thin|light|medium|bold|black|heavy)(?!\p{L})/

    SLANT = /(?<!\p{L})(?:italic|oblique|inclined|slanted)(?!\p{L})/

    WORD_END = /(?<=\p{Ll})(?=\p{Lu})/

    def self.of(styles) = found(styles.map { it.gsub(WORD_END, " ").downcase })

    def self.found(words) = new(weight(words), words.any?(SLANT))

    def self.weight(words) = words.grep(WEIGHT).first&.slice(WEIGHT)&.then { WEIGHTS.fetch(it.delete(" -")) }

    private_class_method :found, :weight
  end
  private_constant :StyleWords
end
