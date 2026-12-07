require "discordrb"
require "net/http"
require "json"


token = File.read("token.txt").strip
bot = Discordrb::Bot.new(token: token, intents: [:server_messages])

bot.message(content: "!hej") do |event|
  event.respond("Hej #{event.user.name}!")
end

bot.message(content: "Fråga mig hur jag mår") do |event|
  event.respond("Hur mår du #{event.user.name}?")
end

bot.message(start_with: "!hund") do |event|
  #if event.content == "!hund"
  #  body = Net::HTTP.get(URI("https://dog.ceo/api/breeds/image/random"))
  #end

  #breed = event.content
  #for i in 1..6 do  #Den här tar bort "!hund " och lämnar kvar det som står efteråt
  #  breed = breed[1..-1]  #breed[1..-1] returnerar andra bokstaven till och med sista i strängen
  #  p breed
  #end

  begin
    body = Net::HTTP.get(URI("https://dog.ceo/api/breed/#{snip_first_letters(event.content, 6)}/image/random"))
    data = JSON.parse(body)
    event.respond(data["message"])
  rescue SocketError
    event.respond("Jag får inte tag på hundarna just nu.")
  end
end

def snip_first_letters(string, amount)
  for i in 1..amount do  #Den här tar bort "!hund " och lämnar kvar det som står efteråt
    string = string[1..-1]  #breed[1..-1] returnerar andra bokstaven till och med sista i strängen
    p string
  end
end

bot.run
