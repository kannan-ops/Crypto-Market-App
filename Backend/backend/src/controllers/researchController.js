const researchService = require('../services/researchService');
const { sendSuccess } = require('../utils/response');

const createResearch = async (req, res, next) => {
  try {
    const { userId, coinId, title, notes, rating } = req.body;
    const data = await researchService.createResearch(userId, coinId, title, notes, rating);
    sendSuccess(res, data, 'Research created successfully', 201);
  } catch (error) {
    next(error);
  }
};

const getResearch = async (req, res, next) => {
  try {
    const userId = req.query.userId ? parseInt(req.query.userId, 10) : undefined;
    const coinId = req.query.coinId;
    const data = await researchService.getResearch(userId, coinId);
    const message = data.length === 0 ? 'No research notes found' : 'Request successful';
    sendSuccess(res, data, message);
  } catch (error) {
    next(error);
  }
};

const getResearchById = async (req, res, next) => {
  try {
    const id = parseInt(req.params.id, 10);
    const data = await researchService.getResearchById(id);
    sendSuccess(res, data);
  } catch (error) {
    next(error);
  }
};

const updateResearch = async (req, res, next) => {
  try {
    const id = parseInt(req.params.id, 10);
    const { title, notes, rating } = req.body;
    const data = await researchService.updateResearch(id, title, notes, rating);
    sendSuccess(res, data, 'Research updated successfully');
  } catch (error) {
    next(error);
  }
};

const deleteResearch = async (req, res, next) => {
  try {
    const id = parseInt(req.params.id, 10);
    const data = await researchService.deleteResearch(id);
    sendSuccess(res, data, 'Research deleted successfully');
  } catch (error) {
    next(error);
  }
};

module.exports = {
  createResearch,
  getResearch,
  getResearchById,
  updateResearch,
  deleteResearch
};
