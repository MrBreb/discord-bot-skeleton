require "discordrb"
require "net/http"
require "json"
require_relative "quote_book"

token = File.read("token.txt").strip
bot = Discordrb::Bot.new(token: token, intents: [:server_messages])
book = QuoteBook.new
previous_quote = ""

bot.message(content: "!hej") do |event|
  event.respond("Hej #{event.user.name}!")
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
      if data["code"] == 404 && data["status"] == "error"
        data["message"] = "Hundrasen finns inte (kontrollera stavning och att rasnamnet är på ENGELSKA)"
      elsif data["code"] != 404 && data["status"] == "error"
        data["message"] = "En okänd error har uppstått, testa igen om en stund"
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

bot.message(start_with: "!citat ny") do |event|
  text = event.content.delete_prefix("!citat ny") 
  begin
    raise ArgumentError, "Ett citat får inte vara längre än 200 ord" if text.length > 200
    book.add(text)
    event.respond("Sparat. Citatboken har #{book.count} citat.")
  rescue ArgumentError => error
    event.respond(error.message)
  end
end

bot.message(content: "!citat") do |event|
  quote = book.random
  if book.count > 1
    while previous_quote == quote
      quote = book.random
    end
    previous_quote = quote
    event.respond(quote)
  elsif book.count == 1
    event.respond(quote)
  else
    event.respond("Citatboken är tom.")
  end
end

bot.message(content: "!citat alla") do |event|
  for i in 1..book.count do
    event.respond("#{i.to_s}: #{book.specific(i)}")
  end
end

bot.message(content: "!citat seed") do |event|
  event.respond("Lägger till 9 citat i citatboken...")
  for i in 1..9 do
    book.add(i.to_s)
  end
  event.respond("Sparat. Citatboken har #{book.count} citat.")
end

bot.run
