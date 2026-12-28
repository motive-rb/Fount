# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  class GenericFamilies < Data.define(:families)
    MACOS = {
      serif: ["Times"],
      sans_serif: ["Helvetica"],
      monospace: ["Menlo"],
      cursive: ["Apple Chancery"],
      fantasy: ["Papyrus"],
      math: ["STIX Two Math"],
      system_ui: ["System Font"],
      ui_sans_serif: ["System Font"],
      ui_serif: [".New York"],
      ui_monospace: [".SF NS Mono"],
      ui_rounded: [".SF NS Rounded"],
    }.freeze

    WINDOWS = {
      serif: ["Times New Roman"],
      sans_serif: ["Arial"],
      monospace: ["Consolas", "Courier New"],
      cursive: ["Comic Sans MS"],
      fantasy: ["Impact"],
      math: ["Cambria Math"],
      system_ui: ["Segoe UI"],
    }.freeze

    SANS_SERIF = ["Noto Sans", "DejaVu Sans", "Arial", "Liberation Sans", "Nimbus Sans"].freeze

    OTHERS = {
      serif: ["Noto Serif", "DejaVu Serif", "Times New Roman", "Liberation Serif", "Nimbus Roman"],
      sans_serif: SANS_SERIF,
      monospace: ["Noto Sans Mono", "DejaVu Sans Mono", "Courier New", "Liberation Mono", "Nimbus Mono PS"],
      cursive: ["Comic Sans MS", "Z003"],
      fantasy: ["Impact"],
      math: ["Latin Modern Math", "STIX Two Math", "DejaVu Math TeX Gyre"],
      system_ui: ["Adwaita Sans", "Ubuntu Sans", "Cantarell", *SANS_SERIF].freeze,
    }.freeze

    OPTION = Option.new(:family, MACOS, ["a family's name"])

    def self.on(platform) = new(platform.pick(macos: MACOS, windows: WINDOWS, others: OTHERS))

    def self.standard = on(Platform.standard)

    def names(family) = family.is_a?(Symbol) ? stand_ins(family) : [family]

    private def stand_ins(generic)
      OPTION.fetch(generic)
      families.fetch(generic, [])
    end
  end
  private_constant :GenericFamilies
end
