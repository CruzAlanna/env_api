Rails.application.routes.draw do
  get '/museum' => 'artworks#display'
  get '/news' => 'news#info'
  
  get '/workers' => 'workers#display'
end
