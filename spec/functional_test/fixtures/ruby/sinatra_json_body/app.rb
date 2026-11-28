require 'sinatra'
require 'json'

post '/webhook' do
  data = JSON.parse(request.body.read)
  secret = data['secret']
  order_id = data['orderId']
  'ok'
end

get '/health' do
  'ok'
end
