require 'spec_helper'

RSpec.describe CabbageDoc::Highlighter do
  it 'wraps highlighted code in div.highlight without deprecation warnings' do
    html = nil
    expect { html = described_class.new.format('curl -u a:b https://x', :sh) }.not_to output(/DEPRECATED/).to_stderr
    expect(html).to start_with('<div class="highlight"><pre class="highlight"><code>')
    expect(html).to end_with('</code></pre></div>')
  end
end

RSpec.describe CabbageDoc::Request do
  it 'loads with its stdlib dependencies (ostruct is a bundled gem on Ruby 3.5+)' do
    expect(described_class).to be_a(Class)
    expect(defined?(OpenStruct)).to be_truthy
  end
end
