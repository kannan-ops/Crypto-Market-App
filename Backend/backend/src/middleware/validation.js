const { ZodError } = require('zod');
const { sendError } = require('../utils/response');

const validateRequest = (schema) => {
  return async (req, res, next) => {
    try {
      await schema.parseAsync({
        body: req.body,
        query: req.query,
        params: req.params,
      });
      next();
    } catch (error) {
      if (error instanceof ZodError) {
        const details = (error.errors || []).map(e => `${(e.path || []).join('.')}: ${e.message}`).join(', ');
        return sendError(res, details || 'Invalid request input', 'Validation failed', 400);
      }
      next(error);
    }
  };
};

module.exports = { validateRequest };
