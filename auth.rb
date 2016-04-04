module Precious
  class App < Sinatra::Base
    use Rack::Auth::Basic, "Restricted Area" do |username, password|
      [username, password] == ["yamamoto-febc", "sakuracloud"]
    end
  end
end