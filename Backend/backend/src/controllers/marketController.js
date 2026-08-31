const marketService = require('../services/marketService');
const { sendSuccess } = require('../utils/response');

const getMarketStats = async (req, res, next) => {
  try {
    const data = await marketService.getMarketStats();
    sendSuccess(res, data);
  } catch (error) {
    next(error);
  }
};

module.exports = {
  getMarketStats
};
