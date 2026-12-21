require 'spec_helper'
require 'rack/test'
require 'tmpdir'
require 'fileutils'

RSpec.describe 'CabbageDoc::Web' do
  include Rack::Test::Methods

  def app
    CabbageDoc::Web
  end

  before(:all) do
    @root = Dir.mktmpdir('cabbagedoc')
    FileUtils.cp_r(File.join(__dir__, 'fixtures', 'doc', '.'), @root)
    source = File.join(__dir__, 'fixtures', 'app', '*.rb')

    CabbageDoc.configure do |config|
      config.domain = 'example.com'
      config.root = @root
      config.dev = true
      config.auto_generate = false
      config.examples = true
      config.path = '/'
      config.asset_path = '/'
      config.controllers = proc { CabbageDoc.glob(source).call }
      config.authentication = proc do |auth, request|
        auth.configurable = %i[subdomain token]
        auth.visibility = %i[public private]
        auth.username = request.params['token']
        auth.password = 'x'
      end
      config.welcome = File.read(File.join(@root, 'welcome.md'))
    end

    CabbageDoc::Generator.perform(:all)
  end

  # Sinatra 4 only permits localhost hosts outside production.
  before { header 'Host', 'localhost'; app.set :raise_errors, true; app.set :show_exceptions, false }

  after(:all) { FileUtils.remove_entry(@root) }

  describe 'GET /' do
    before { get '/' }

    it 'renders the index with welcome, authentication and api sections' do
      expect(last_response.status).to eq(200)
      body = last_response.body
      expect(body).to include('<h1>Cabbage Doc</h1>')
      expect(body).to include('<strong>world</strong>')
      expect(body).to include('<b>raw</b>')
      expect(body).to include('name="subdomain"')
      expect(body).to include('/resources')
      expect(body).to include('<select')
      expect(body).to include('<div class="highlight"><pre class="highlight ruby">')
    end

    it 'does not escape markdown output' do
      expect(last_response.body).not_to include('&lt;strong&gt;')
      expect(last_response.body).not_to include('&lt;h1')
    end
  end

  describe 'GET /:slug' do
    it 'renders an existing page' do
      get '/about'
      expect(last_response.status).to eq(200)
      expect(last_response.body).to include('<em>page</em>')
      expect(last_response.body).to include('&lt; Back')
    end

    it 'returns 404 for an unknown page' do
      get '/missing'
      expect(last_response.status).to eq(404)
      expect(last_response.body).to include('Page not found.')
    end
  end

  describe 'GET /api/:id' do
    it 'returns 503 with the id when no response is cached' do
      get '/api/abc'
      expect(last_response.status).to eq(503)
      expect(JSON.parse(last_response.body)).to eq('id' => 'abc')
    end
  end
end
