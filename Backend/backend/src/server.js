const app = require('./app');
const { testConnection } = require('./config/connection');
const { initializeDatabase } = require('./config/initDatabase');

const PORT = parseInt(process.env.PORT || '3002', 10);
const HOST = '0.0.0.0';

async function startServer() {
  try {
    await testConnection();
    await initializeDatabase();

    app.listen(PORT, HOST, () => {
      console.log('Server running on http://0.0.0.0:' + PORT);
    });
  } catch (error) {
    console.error('Failed to start server:', error);
    process.exit(1);
  }
}

startServer();
