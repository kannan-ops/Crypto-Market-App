const sendSuccess = (res, data, message = 'Request successful', statusCode = 200) => {
  return res.status(statusCode).json({
    success: true,
    data: data !== undefined ? data : {},
    message
  });
};

const sendError = (res, error, message = 'Something went wrong', statusCode = 500) => {
  let errorString = 'Internal error';
  if (typeof error === 'string') {
    errorString = error;
  } else if (error instanceof Error) {
    errorString = error.message;
  } else if (Array.isArray(error)) {
    errorString = error.map(e => e.message || JSON.stringify(e)).join(', ');
  } else if (error) {
    errorString = JSON.stringify(error);
  }

  return res.status(statusCode).json({
    success: false,
    data: null,
    message,
    error: errorString
  });
};

module.exports = {
  sendSuccess,
  sendError
};
