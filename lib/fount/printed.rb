# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  module Printed
    def self.words
      one_line(yield.to_s)
    rescue
      # Printing is how a person looks at what went wrong, so it says what it
      # can of a damaged or missing file.
      ""
    end

    def self.one_line(text) =
      # A name can have line breaks, and a tag is four bytes of any value.
      text.dup.force_encoding(Encoding::UTF_8).scrub("?").gsub(/[[:cntrl:]\u2028\u2029]+/, " ").strip

    private_class_method :one_line

    def inspect = "#<#{headed(printed.reject(&:empty?).join(', '))}>"

    def to_s = inspect

    def pretty_print(printer) = printer.text(inspect)

    private def headed(line) = [self.class.name, line].reject(&:empty?).join(" ")
  end
  private_constant :Printed
end
