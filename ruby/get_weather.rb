require 'httparty'

response = HTTPart.get(
    "https://api.openweathermap.org/data/2.5/weather",
    query: {q: 'Apex', appid: "API_KEY", units: 'C'})

if response.success?
  data = response.parsed_response
  puts "Weather: #{data['weather'][0]['description']}"
  puts "Tempreature: #{data['main']['temp']}C"
else
  puts "API Error: #{response.code} #{response.message}"
end
