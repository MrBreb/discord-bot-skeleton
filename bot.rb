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
  if event.content.length < 6
    begin
      body = Net::HTTP.get(URI("https://dog.ceo/api/breeds/image/random"))
      data = JSON.parse(body)
      event.respond(data["message"])
    rescue
      event.respond("Jag får inte tag på hundarna just nu.")
    end
  else
    begin
      body = Net::HTTP.get(URI("https://dog.ceo/api/breed/#{snip_first_letters(event.content, 6)}/images/random"))
      data = JSON.parse(body)
      if data["message"] == "Breed not found (main breed does not exist)"
        data["message"] = "Hundrasen finns inte (kontrollera stavning och att rasnamnet är på ENGELSKA)"
      end
      event.respond(data["message"])
    rescue SocketError
      event.respond("Jag får inte tag på hundarna just nu.")
    end
  end
end

def snip_first_letters(string, amount)
  for i in 1..amount do  #Den här tar bort t.ex "!hund " och lämnar kvar det som står efteråt
    string = string[1..-1]  #breed[1..-1] returnerar andra bokstaven till och med sista i strängen
    #p string
  end
  return string
end

bot.run
