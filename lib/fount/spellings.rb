# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 setdef
# SPDX-License-Identifier: AGPL-3.0-or-later

module Fount
  module Spellings
    FOLLOWING = /[\p{M}\p{Grapheme_Cluster_Break=V}\p{Grapheme_Cluster_Break=T}]/

    LONGEST = 4

    def self.in(text) =
      # Ruby takes several times as long to find grapheme clusters as it does
      # characters, and most texts write each letter as one character.
      text.match?(FOLLOWING) ? clusters(text).flat_map { spelled(it) } : text.chars

    def self.spelled(cluster) =
      # A text can put any number of marks on a letter, and a face keeps the
      # spellings it has set, so a long one would take up its memory.
      (cluster.length > LONGEST) ? cluster.chars : [cluster]

    def self.clusters(text) =
      # A format character or an ignorable one, such as a variation selector,
      # is a spelling of its own, so it keeps no letter from being composed.
      text.split(/(\p{Cf}|\p{Default_Ignorable_Code_Point})/).flat_map { it.to_s.grapheme_clusters }

    private_class_method :spelled, :clusters
  end
  private_constant :Spellings
end
