const watchlistService = require('../services/watchlistService');
const { sendSuccess } = require('../utils/response');

const getWatchlist = async (req, res, next) => {
  try {
    const userId = req.query.userId ? parseInt(req.query.userId, 10) : 1; 
    const data = await watchlistService.getWatchlist(userId);
    const message = data.length === 0 ? 'Watchlist is empty' : 'Request successful';
    sendSuccess(res, data, message);
  } catch (error) {
    next(error);
  }
};

const addWatchlist = async (req, res, next) => {
  try {
    const { userId, coinId } = req.body;
    const data = await watchlistService.addWatchlist(userId, coinId);
    sendSuccess(res, data, 'Added to watchlist successfully', 201);
  } catch (error) {
    next(error);
  }
};

const removeWatchlist = async (req, res, next) => {
  try {
    const coinId = req.params.coinId;
    const userId = req.query.userId ? parseInt(req.query.userId, 10) : (req.body?.userId ? parseInt(req.body.userId, 10) : 1);
    const data = await watchlistService.removeWatchlist(userId, coinId);
    sendSuccess(res, data, 'Removed from watchlist successfully');
  } catch (error) {
    next(error);
  }
};

module.exports = {
  getWatchlist,
  addWatchlist,
  removeWatchlist
};
