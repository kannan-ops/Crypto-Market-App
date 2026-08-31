const coinGeckoService = require('./coinGeckoService');

const getMarketStats = async () => {
  return await coinGeckoService.getMarketStats();
};

module.exports = {
  getMarketStats
};
