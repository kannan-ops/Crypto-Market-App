const { z } = require('zod');

const getCoinsSchema = z.object({
  query: z.object({
    page: z.string().optional().transform((val) => (val ? parseInt(val, 10) : 1)),
    limit: z.string().optional().transform((val) => (val ? parseInt(val, 10) : 20)),
    search: z.string().optional(),
    sortBy: z.string().optional(),
    sortOrder: z.enum(['asc', 'desc', 'ASC', 'DESC']).optional().transform(v => v ? v.toLowerCase() : 'desc'),
    minMarketCap: z.string().optional(),
    maxMarketCap: z.string().optional()
  })
});

const getCoinHistorySchema = z.object({
  params: z.object({
    id: z.string({ required_error: 'Coin ID is required' }).min(1)
  }),
  query: z.object({
    range: z.enum(['1D', '7D', '30D', '1Y', '1d', '7d', '30d', '1y']).optional().transform(v => v ? v.toUpperCase() : '7D')
  })
});

const searchCoinsSchema = z.object({
  query: z.object({
    q: z.string().optional().default('')
  })
});

const getWatchlistSchema = z.object({
  query: z.object({
    userId: z.string().optional().transform((val) => (val ? parseInt(val, 10) : 1))
  })
});

const addWatchlistSchema = z.object({
  body: z.object({
    userId: z.number({ required_error: 'User ID is required' }).int().positive(),
    coinId: z.string({ required_error: 'Coin ID is required' }).min(1)
  })
});

const removeWatchlistSchema = z.object({
  params: z.object({
    coinId: z.string({ required_error: 'Coin ID is required' }).min(1)
  }),
  query: z.object({
    userId: z.string().optional().transform((val) => (val ? parseInt(val, 10) : 1))
  })
});

const createResearchSchema = z.object({
  body: z.object({
    userId: z.number({ required_error: 'User ID is required' }).int().positive(),
    coinId: z.string({ required_error: 'Coin ID is required' }).min(1),
    title: z.string({ required_error: 'Title is required' }).min(1).max(255),
    notes: z.string({ required_error: 'Notes are required' }).min(1),
    rating: z.number({ required_error: 'Rating is required' }).int().min(1).max(5)
  })
});

const getResearchSchema = z.object({
  query: z.object({
    userId: z.string().optional().transform((val) => (val ? parseInt(val, 10) : undefined)),
    coinId: z.string().optional()
  })
});

const updateResearchSchema = z.object({
  params: z.object({
    id: z.string({ required_error: 'Research ID is required' }).transform((val) => parseInt(val, 10))
  }),
  body: z.object({
    title: z.string().min(1).max(255).optional(),
    notes: z.string().min(1).optional(),
    rating: z.number().int().min(1).max(5).optional()
  })
});

const deleteResearchSchema = z.object({
  params: z.object({
    id: z.string({ required_error: 'Research ID is required' }).transform((val) => parseInt(val, 10))
  })
});

module.exports = {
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
};
