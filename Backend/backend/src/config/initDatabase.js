const { pool } = require('./connection');

async function createUsersTable() {
  const query = `
    CREATE TABLE IF NOT EXISTS users (
      id INT AUTO_INCREMENT PRIMARY KEY,
      name VARCHAR(255) NOT NULL,
      email VARCHAR(255) UNIQUE NOT NULL,
      created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
      updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
      INDEX (email)
    )
  `;
  await pool.query(query);
}

async function createCoinsTable() {
  const query = `
    CREATE TABLE IF NOT EXISTS coins (
      id INT AUTO_INCREMENT PRIMARY KEY,
      coin_gecko_id VARCHAR(255) UNIQUE NOT NULL,
      symbol VARCHAR(50) NOT NULL,
      name VARCHAR(255) NOT NULL,
      image TEXT,
      created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
      updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
      INDEX (coin_gecko_id),
      INDEX (symbol)
    )
  `;
  await pool.query(query);
}

async function createWatchlistsTable() {
  const query = `
    CREATE TABLE IF NOT EXISTS watchlists (
      id INT AUTO_INCREMENT PRIMARY KEY,
      user_id INT NOT NULL,
      coin_id INT NOT NULL,
      created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
      FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
      FOREIGN KEY (coin_id) REFERENCES coins(id) ON DELETE CASCADE,
      UNIQUE (user_id, coin_id)
    )
  `;
  await pool.query(query);
}

async function createResearchNotesTable() {
  const query = `
    CREATE TABLE IF NOT EXISTS research_notes (
      id INT AUTO_INCREMENT PRIMARY KEY,
      user_id INT NOT NULL,
      coin_id INT NOT NULL,
      title VARCHAR(255) NOT NULL,
      notes TEXT NOT NULL,
      rating INT CHECK (rating >= 1 AND rating <= 5),
      created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
      updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
      FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
      FOREIGN KEY (coin_id) REFERENCES coins(id) ON DELETE CASCADE,
      INDEX (user_id),
      INDEX (coin_id)
    )
  `;
  await pool.query(query);
}

async function createPriceHistoryTable() {
  const query = `
    CREATE TABLE IF NOT EXISTS price_history (
      id INT AUTO_INCREMENT PRIMARY KEY,
      coin_id INT NOT NULL,
      price DECIMAL(24, 10) NOT NULL,
      timestamp TIMESTAMP NOT NULL,
      FOREIGN KEY (coin_id) REFERENCES coins(id) ON DELETE CASCADE,
      INDEX (coin_id, timestamp)
    )
  `;
  await pool.query(query);
}

async function createDemoUser() {
  const query = `
    INSERT INTO users (id, name, email) 
    VALUES (1, 'Demo User', 'demo@example.com')
    ON DUPLICATE KEY UPDATE name=name
  `;
  await pool.query(query);
}

async function initializeDatabase() {
  try {
    await createUsersTable();
    await createCoinsTable();
    await createWatchlistsTable();
    await createResearchNotesTable();
    await createPriceHistoryTable();
    await createDemoUser();
    console.log('Database tables verified successfully');
  } catch (error) {
    console.error('Failed to initialize database tables:', error);
    process.exit(1);
  }
}

module.exports = {
  initializeDatabase
};
