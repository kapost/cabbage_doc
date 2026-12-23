require 'redcarpet'
require 'rouge'
require 'rouge/plugins/redcarpet'

module CabbageDoc
  module Markdown
    class HighlightedHTML < Redcarpet::Render::HTML
      include Rouge::Plugins::Redcarpet

      # Rouge < 3 wrapped every code block in a `div.highlight`; keep that markup so
      # existing stylesheets keep working.
      def block_code(code, language)
        "<div class=\"highlight\">#{super}</div>"
      end
    end

    class << self
      def new
        Redcarpet::Markdown.new(
          HighlightedHTML.new,
          tables: true,
          fenced_code_blocks: true,
          disable_indented_code_blocks: true,
          autolink: true,
          no_intra_emphasis: true,
          strikethrough: true,
          space_after_headers: true,
          with_toc_data: true,
          hard_wrap: true
        )
      end
    end
  end
end
