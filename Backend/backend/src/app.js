require('dotenv').config();
const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const rateLimit = require('express-rate-limit');
const { errorHandler } = require('./middleware/errorHandler');
const { sendError } = require('./utils/response');
const coinController = require('./controllers/coinController');
const marketController = require('./controllers/marketController');
const watchlistController = require('./controllers/watchlistController');
const researchController = require('./controllers/researchController');
const { validateRequest } = require('./middleware/validation');
const {
  getCoinsSchema,
  getCoinHistorySchema,
  searchCoinsSchema,
  getWatchlistSchema,
  addWatchlistSchema,
  removeWatchlistSchema,
  createResearchSchema,
  getResearchSchema,
  updateResearchSchema,
  deleteResearchSchema
} = require('./schemas/validationSchemas');

const app = express();

app.use(helmet());
app.use(cors({ origin: process.env.CORS_ORIGIN || '*' }));
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: parseInt(process.env.RATE_LIMIT_MAX || '1000', 10),
  standardHeaders: true,
  legacyHeaders: false,
  message: {
    success: false,
    data: null,
    message: 'Too many requests, please try again later.',
    error: 'Rate limit exceeded'
  }
});
app.use(limiter);

// HEALTH ROUTES
app.get(['/health', '/api/health'], (req, res) => res.status(200).json({ status: 'ok', success: true, timestamp: new Date().toISOString() }));

// COINS ROUTES
app.get('/api/coins/search', validateRequest(searchCoinsSchema), coinController.searchCoins);
app.get('/api/coins/:id/history', validateRequest(getCoinHistorySchema), coinController.getCoinHistory);
app.get('/api/coins/:id/market', coinController.getCoinMarket);
app.get('/api/coins/:id', coinController.getCoinDetails);
app.get('/api/coins', validateRequest(getCoinsSchema), coinController.getCoins);

// MARKET ROUTES
app.get('/api/market/stats', marketController.getMarketStats);

// WATCHLIST ROUTES
app.get('/api/watchlist', validateRequest(getWatchlistSchema), watchlistController.getWatchlist);
app.post('/api/watchlist', validateRequest(addWatchlistSchema), watchlistController.addWatchlist);
app.delete('/api/watchlist/:coinId', validateRequest(removeWatchlistSchema), watchlistController.removeWatchlist);

// RESEARCH ROUTES
app.post('/api/research', validateRequest(createResearchSchema), researchController.createResearch);
app.get('/api/research', validateRequest(getResearchSchema), researchController.getResearch);
app.get('/api/research/:id', researchController.getResearchById);
app.put('/api/research/:id', validateRequest(updateResearchSchema), researchController.updateResearch);
app.delete('/api/research/:id', validateRequest(deleteResearchSchema), researchController.deleteResearch);

// 404 Handler
app.use((req, res) => {
  sendError(res, `Route ${req.originalUrl} not found`, 'Not Found', 404);
});

// Global Error Handler
app.use(errorHandler);

module.exports = app;
