require 'rouge'

module CabbageDoc
  class Highlighter
    attr_accessor :formatter, :lexers

    def initialize(options = {})
      @options = { css_class: 'highlight' }.merge(options)
      # Rouge::Formatters::HTMLLegacy is deprecated; keep its markup with the plain formatter.
      self.formatter = Rouge::Formatters::HTML.new
      self.lexers = {}
    end

    def format(text, type = 'txt')
      code = formatter.format(find_lexer(text, type).lex(text))
      %(<div class="highlight"><pre class="#{@options[:css_class]}"><code>#{code}</code></pre></div>)
    end

    private

    def find_lexer(text, type)
      self.lexers[type.to_sym] ||= Rouge::Lexer.guess(source: text,
                                                      filename: "highlight.#{type}").new
    end
  end
end
