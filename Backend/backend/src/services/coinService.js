const coinGeckoService = require('./coinGeckoService');

const getCoins = async (params) => {
  return await coinGeckoService.getCoinsList(params);
};

const getCoinDetails = async (id) => {
  return await coinGeckoService.getCoinDetails(id);
};

const searchCoins = async (query) => {
  return await coinGeckoService.searchCoins(query);
};

const getCoinHistory = async (id, days) => {
  return await coinGeckoService.getCoinHistory(id, days);
};

module.exports = {
  getCoins,
  getCoinDetails,
  searchCoins,
  getCoinHistory
};
