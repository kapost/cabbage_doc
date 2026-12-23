require 'rouge'

module CabbageDoc
  class Highlighter
    attr_accessor :formatter, :lexers

    def initialize(options = {})
      @options = { css_class: 'highlight' }.merge(options)
      # Rouge::Formatters::HTMLLegacy is deprecated; compose the same behaviour from its supported formatters.
      base = @options[:inline_theme] ? Rouge::Formatters::HTMLInline.new(@options[:inline_theme])
                                     : Rouge::Formatters::HTML.new
      self.formatter = @options[:line_numbers] ? Rouge::Formatters::HTMLTable.new(base, @options) : base
      self.lexers = {}
    end

    def format(text, type = 'txt')
      code = formatter.format(find_lexer(text, type).lex(text))
      return code unless @options.fetch(:wrap, true)

      %(<div class="highlight"><pre class="#{@options[:css_class]}"><code>#{code}</code></pre></div>)
    end

    private

    def find_lexer(text, type)
      self.lexers[type.to_sym] ||= Rouge::Lexer.guess(source: text,
                                                      filename: "highlight.#{type}").new
    end
  end
end
