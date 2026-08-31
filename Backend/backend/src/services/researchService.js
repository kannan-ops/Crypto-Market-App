const { pool } = require('../config/connection');
const { getCoinIdByGeckoId, createCoin, verifyUserExists } = require('./watchlistService');
const coinGeckoService = require('./coinGeckoService');

const createResearch = async (userId, coinId, title, notes, rating) => {
  await verifyUserExists(userId);

  const cleanCoinId = (coinId || '').trim().toLowerCase();
  let localCoinId = await getCoinIdByGeckoId(cleanCoinId);
  
  if (!localCoinId) {
    try {
      const details = await coinGeckoService.getCoinDetails(cleanCoinId);
      localCoinId = await createCoin(details.id, details.symbol, details.name, details.image);
    } catch (e) {
      const err = new Error(`Coin '${coinId}' not found on CoinGecko`);
      err.status = 404;
      throw err;
    }
  }

  const query = `
    INSERT INTO research_notes (user_id, coin_id, title, notes, rating)
    VALUES (?, ?, ?, ?, ?)
  `;
  const [result] = await pool.query(query, [userId, localCoinId, title, notes, rating]);
  
  const [createdRows] = await pool.query(`
    SELECT r.id, r.user_id as userId, c.coin_gecko_id as coinId, c.symbol, c.name as coinName, r.title, r.notes, r.rating, r.created_at as createdAt, r.updated_at as updatedAt
    FROM research_notes r
    JOIN coins c ON r.coin_id = c.id
    WHERE r.id = ?
  `, [result.insertId]);

  return createdRows[0];
};

const getResearch = async (userId, coinGeckoId) => {
  let query = `
    SELECT 
      r.id, 
      r.user_id as userId, 
      c.coin_gecko_id as coinId, 
      c.symbol, 
      c.name as coinName, 
      r.title, 
      r.notes, 
      r.rating, 
      r.created_at as createdAt, 
      r.updated_at as updatedAt
    FROM research_notes r
    JOIN coins c ON r.coin_id = c.id
    WHERE 1=1
  `;
  const params = [];

  if (userId) {
    query += ` AND r.user_id = ?`;
    params.push(userId);
  }
  
  if (coinGeckoId) {
    query += ` AND LOWER(c.coin_gecko_id) = ?`;
    params.push(coinGeckoId.trim().toLowerCase());
  }

  query += ` ORDER BY r.created_at DESC`;

  const [rows] = await pool.query(query, params);
  return rows || [];
};

const getResearchById = async (id) => {
  const query = `
    SELECT 
      r.id, 
      r.user_id as userId, 
      c.coin_gecko_id as coinId, 
      c.symbol, 
      c.name as coinName, 
      r.title, 
      r.notes, 
      r.rating, 
      r.created_at as createdAt, 
      r.updated_at as updatedAt
    FROM research_notes r
    JOIN coins c ON r.coin_id = c.id
    WHERE r.id = ?
  `;
  const [rows] = await pool.query(query, [id]);
  if (!rows || rows.length === 0) {
    const error = new Error(`Research note with ID ${id} not found`);
    error.status = 404;
    throw error;
  }
  return rows[0];
};

const updateResearch = async (id, title, notes, rating) => {
  // First check if note exists
  await getResearchById(id);

  const fields = [];
  const params = [];

  if (title !== undefined) {
    fields.push('title = ?');
    params.push(title);
  }
  if (notes !== undefined) {
    fields.push('notes = ?');
    params.push(notes);
  }
  if (rating !== undefined) {
    fields.push('rating = ?');
    params.push(rating);
  }

  if (fields.length === 0) {
    return await getResearchById(id);
  }

  params.push(id);
  const query = `
    UPDATE research_notes
    SET ${fields.join(', ')}
    WHERE id = ?
  `;
  
  await pool.query(query, params);
  return await getResearchById(id);
};

const deleteResearch = async (id) => {
  // Verify existence first
  await getResearchById(id);

  const query = `DELETE FROM research_notes WHERE id = ?`;
  await pool.query(query, [id]);
  
  return { success: true, message: `Research note ${id} deleted successfully` };
};

module.exports = {
  createResearch,
  getResearch,
  getResearchById,
  updateResearch,
  deleteResearch
};
