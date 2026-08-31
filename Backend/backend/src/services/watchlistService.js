const { pool } = require('../config/connection');
const coinGeckoService = require('./coinGeckoService');

const verifyUserExists = async (userId) => {
  const [rows] = await pool.query('SELECT id FROM users WHERE id = ?', [userId]);
  if (!rows || rows.length === 0) {
    const error = new Error(`User with ID ${userId} not found`);
    error.status = 404;
    throw error;
  }
  return true;
};

const getCoinIdByGeckoId = async (coinGeckoId) => {
  const cleanId = (coinGeckoId || '').trim().toLowerCase();
  const [rows] = await pool.query('SELECT id FROM coins WHERE LOWER(coin_gecko_id) = ?', [cleanId]);
  return rows[0]?.id;
};

const createCoin = async (coinGeckoId, symbol, name, image) => {
  const query = `
    INSERT INTO coins (coin_gecko_id, symbol, name, image)
    VALUES (?, ?, ?, ?)
    ON DUPLICATE KEY UPDATE symbol=VALUES(symbol), name=VALUES(name), image=VALUES(image)
  `;
  const [result] = await pool.query(query, [coinGeckoId, (symbol || '').toUpperCase(), name, image]);
  return result.insertId || await getCoinIdByGeckoId(coinGeckoId);
};

const getWatchlist = async (userId) => {
  await verifyUserExists(userId);

  const query = `
    SELECT 
      w.id, 
      w.user_id, 
      c.coin_gecko_id as coinId, 
      c.symbol, 
      c.name, 
      c.image, 
      w.created_at
    FROM watchlists w
    JOIN coins c ON w.coin_id = c.id
    WHERE w.user_id = ?
    ORDER BY w.created_at DESC
  `;
  const [rows] = await pool.query(query, [userId]);
  return rows || [];
};

const addWatchlist = async (userId, coinId) => {
  await verifyUserExists(userId);

  const cleanCoinId = (coinId || '').trim().toLowerCase();
  let localCoinId = await getCoinIdByGeckoId(cleanCoinId);
  
  if (!localCoinId) {
    // Fetch coin from CoinGecko to verify existence and cache into coins table
    try {
      const details = await coinGeckoService.getCoinDetails(cleanCoinId);
      localCoinId = await createCoin(details.id, details.symbol, details.name, details.image);
    } catch (e) {
      const err = new Error(`Coin '${coinId}' not found on CoinGecko`);
      err.status = 404;
      throw err;
    }
  }

  // Check for existing duplicate watchlist entry before insert
  const [existing] = await pool.query(
    'SELECT id FROM watchlists WHERE user_id = ? AND coin_id = ?',
    [userId, localCoinId]
  );
  if (existing && existing.length > 0) {
    const error = new Error(`Coin '${coinId}' is already in user watchlist`);
    error.status = 409;
    throw error;
  }

  const query = `
    INSERT INTO watchlists (user_id, coin_id)
    VALUES (?, ?)
  `;
  await pool.query(query, [userId, localCoinId]);
  return { success: true, message: `Coin '${coinId}' added to watchlist` };
};

const removeWatchlist = async (userId, coinId) => {
  await verifyUserExists(userId);

  const cleanCoinId = (coinId || '').trim().toLowerCase();
  const localCoinId = await getCoinIdByGeckoId(cleanCoinId);
  if (!localCoinId) {
    const err = new Error(`Coin '${coinId}' not found in database`);
    err.status = 404;
    throw err;
  }
  
  const query = `
    DELETE FROM watchlists
    WHERE user_id = ? AND coin_id = ?
  `;
  const [result] = await pool.query(query, [userId, localCoinId]);
  
  if (result.affectedRows === 0) {
    const err = new Error(`Coin '${coinId}' was not found in user watchlist`);
    err.status = 404;
    throw err;
  }

  return { success: true, message: `Coin '${coinId}' removed from watchlist` };
};

module.exports = {
  getWatchlist,
  addWatchlist,
  removeWatchlist,
  verifyUserExists,
  getCoinIdByGeckoId,
  createCoin
};
