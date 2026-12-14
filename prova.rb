require_relative "quote_book"

book = QuoteBook.new

quote = book.random

book.add("1")
book.add("2")
book.add("3")
book.add("4")
book.add("5")
book.add("6")
book.add("7")
book.add("8")
book.add("9")

for i in 1..book.count do
  puts i.to_s + book.specific(i)
end


#previous_quote = ""
#for i in 1..5 do
#  if book.count >1
#    while previous_quote == quote
#      puts("Quote before random:" + quote)
#      quote = book.random
#      puts("Quote after random:" + quote)
#    end
#    previous_quote = quote
#    puts(quote)
#    puts(previous_quote)
#  elsif book.count == 1
#    puts(quote)
#  else
#    puts("Citatboken är tom.")
#  end
#end

puts "Klart."