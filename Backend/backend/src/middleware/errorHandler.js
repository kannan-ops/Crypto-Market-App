const { sendError } = require('../utils/response');
const { ZodError } = require('zod');

const errorHandler = (err, req, res, next) => {
  // 1. Zod Validation Error (HTTP 400)
  if (err instanceof ZodError) {
    const errorDetails = err.errors.map(e => `${e.path.join('.')}: ${e.message}`).join(', ');
    return sendError(res, errorDetails, 'Validation failed', 400);
  }

  // 2. CoinGecko / Axios External API Errors
  if (err.isAxiosError) {
    const axiosStatus = err.response?.status;
    if (axiosStatus === 404) {
      return sendError(res, 'Requested resource not found on crypto data provider', 'Not Found', 404);
    }
    if (axiosStatus === 429) {
      return sendError(res, 'Crypto data rate limit exceeded. Please try again shortly.', 'Rate Limit Error', 429);
    }
    if (axiosStatus === 401 || axiosStatus === 403) {
      return sendError(res, 'Authentication error with crypto data provider', 'Forbidden', 403);
    }
    return sendError(res, 'Failed to fetch live data from external crypto service', 'External API Error', 502);
  }

  // 3. MySQL Duplicate Key Error (HTTP 409)
  if (err.code === 'ER_DUP_ENTRY') {
    return sendError(res, 'Record already exists', 'Conflict', 409);
  }

  // 4. Custom status code attached to Error object
  const statusCode = err.status || (err.statusCode ? err.statusCode : 500);
  const message = err.message || 'Something went wrong';

  sendError(res, message, message, statusCode);
};

module.exports = { errorHandler };
