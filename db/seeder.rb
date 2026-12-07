require 'sqlite3'

# Ange sökvägen direkt istället för via config
DB_PATH = 'bot_database.sqlite3'

db = SQLite3::Database.new(DB_PATH)

puts "Använder databasen: #{DB_PATH}"

puts "🧹 Tar bort gamla tabeller..."
db.execute('DROP TABLE IF EXISTS todos')

puts "🧱 Skapar tabeller..."
# Lagt till user_id och guild_id som TEXT (Discord IDs är för stora för vanliga integers)
db.execute(<<-SQL)
  CREATE TABLE todos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id TEXT NOT NULL,
    guild_id TEXT,
    name TEXT NOT NULL,
    description TEXT,
    category INTEGER DEFAULT 0,
    completed INTEGER DEFAULT 0
  )
SQL

puts "🍎 Fyller på med testdata..."
# Byt ut '123456789012345678' mot ditt eget Discord User ID om du vill testa dina egna todos direkt
test_user_id = '123456789012345678'
test_guild_id = '987654321098765432'

db.execute(
  'INSERT INTO todos (user_id, guild_id, name, description, category, completed) VALUES (?, ?, ?, ?, ?, ?)',
  [test_user_id, test_guild_id, 'Köp mjölk', '3 liter mellanmjölk, eko', 0, 1]
)

db.execute(
  'INSERT INTO todos (user_id, guild_id, name, description, category, completed) VALUES (?, ?, ?, ?, ?, ?)',
  [test_user_id, test_guild_id, 'Köp julgran', 'En rödgran', 0, 0]
)

db.execute(
  'INSERT INTO todos (user_id, guild_id, name, description, category, completed) VALUES (?, ?, ?, ?, ?, ?)',
  [test_user_id, test_guild_id, 'Pynta gran', 'Glöm inte lamporna i granen och tomten', 1, 0]
)

puts "✅ Databasen är seedad!"
