const coinService = require('../services/coinService');
const { sendSuccess } = require('../utils/response');

const getCoins = async (req, res, next) => {
  try {
    const data = await coinService.getCoins(req.query);
    const message = data.length === 0 ? 'No coins found matching criteria' : 'Request successful';
    sendSuccess(res, data, message);
  } catch (error) {
    next(error);
  }
};

const getCoinDetails = async (req, res, next) => {
  try {
    const data = await coinService.getCoinDetails(req.params.id);
    sendSuccess(res, data);
  } catch (error) {
    next(error);
  }
};

const searchCoins = async (req, res, next) => {
  try {
    const data = await coinService.searchCoins(req.query.q);
    const message = (!data || data.length === 0) ? 'No coins found' : 'Request successful';
    sendSuccess(res, data || [], message);
  } catch (error) {
    next(error);
  }
};

const getCoinHistory = async (req, res, next) => {
  try {
    const data = await coinService.getCoinHistory(req.params.id, req.query.range);
    sendSuccess(res, data || []);
  } catch (error) {
    next(error);
  }
};

const getCoinMarket = async (req, res, next) => {
  try {
    const details = await coinService.getCoinDetails(req.params.id);
    const data = {
      id: details.id,
      name: details.name,
      symbol: details.symbol,
      marketCap: details.marketCap,
      market_cap: details.marketCap,
      totalVolume: details.totalVolume,
      total_volume: details.totalVolume,
      high24h: details.high24h,
      high_24h: details.high24h,
      low24h: details.low24h,
      low_24h: details.low24h,
      priceChangePercentage24h: details.priceChangePercentage24h,
      price_change_percentage_24h: details.priceChangePercentage24h,
      circulatingSupply: details.circulatingSupply,
      circulating_supply: details.circulatingSupply,
      totalSupply: details.totalSupply,
      total_supply: details.totalSupply,
      maxSupply: details.maxSupply,
      max_supply: details.maxSupply
    };
    sendSuccess(res, data);
  } catch (error) {
    next(error);
  }
};

module.exports = {
  getCoins,
  getCoinDetails,
  searchCoins,
  getCoinHistory,
  getCoinMarket
};
