# seeder.rb
require 'sqlite3'

DB_PATH = 'bot_database.sqlite3'

def seed_database(target_user_id = '123456789012345678', target_guild_id = '987654321098765432')
  db = SQLite3::Database.new(DB_PATH)

  db.execute('DROP TABLE IF EXISTS todos')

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

  db.execute(
    'INSERT INTO todos (user_id, guild_id, name, description, category, completed) VALUES (?, ?, ?, ?, ?, ?)',
    [target_user_id.to_s, target_guild_id.to_s, 'Köp mjölk', '3 liter mellanmjölk, eko', 0, 1]
  )

  db.execute(
    'INSERT INTO todos (user_id, guild_id, name, description, category, completed) VALUES (?, ?, ?, ?, ?, ?)',
    [target_user_id.to_s, target_guild_id.to_s, 'Köp julgran', 'En rödgran', 0, 0]
  )

  db.execute(
    'INSERT INTO todos (user_id, guild_id, name, description, category, completed) VALUES (?, ?, ?, ?, ?, ?)',
    [target_user_id.to_s, target_guild_id.to_s, 'Pynta gran', 'Glöm inte lamporna i granen och tomten', 1, 0]
  )
ensure
  # Stänger alltid anslutningen så databasen inte låser sig när boten ska läsa från den sen
  db&.close
end

# Gör att du fortfarande kan köra filen manuellt i terminalen med "ruby seeder.rb"
if __FILE__ == $PROGRAM_NAME
  puts "🌱 Kör manuell seeding..."
  seed_database
  puts "✅ Klar!"
end
