# Crypto Market Backend

This is the backend API for the Crypto Market application, built using Node.js, Express, and MySQL.

## Requirements
- Node.js (v14 or newer)
- MySQL database

## Setup
1. Clone the repository and navigate to the `backend` folder.
2. Run `npm install` to install dependencies.
3. Configure the `.env` file (see `.env.example`).
   - The database used is `crypto_market`. Ensure it is created in MySQL.
4. Run the server using `npm start` or `node src/server.js`.

The server will automatically connect to the database, verify it, and create required tables (`users`, `coins`, `watchlists`, `research_notes`, `price_history`) along with a demo user if they do not exist.

## API Base URL
`http://localhost:5000/api`

## Endpoints

### Health
- `GET /api/health`: Verify server and database status

### Coins
- `GET /api/coins`: List coins
- `GET /api/coins/:id`: Get coin details
- `GET /api/coins/search?q=bitcoin`: Search coins
- `GET /api/coins/:id/history?range=7D`: Get coin price history (1D, 7D, 30D, 1Y)
- `GET /api/coins/:id/market`: Get coin market stats

### Market
- `GET /api/market/stats`: Get global market statistics

### Watchlist
- `GET /api/watchlist?userId=1`: Get user's watchlist
- `POST /api/watchlist`: Add to watchlist (body: `{ userId: 1, coinId: "bitcoin" }`)
- `DELETE /api/watchlist/:coinId?userId=1`: Remove from watchlist

### Research
- `GET /api/research`: Get research notes
- `POST /api/research`: Create note (body: `{ userId: 1, coinId: "bitcoin", title: "...", notes: "...", rating: 5 }`)
- `GET /api/research/:id`: Get a specific note
- `PUT /api/research/:id`: Update note
- `DELETE /api/research/:id`: Delete note

## Response Format
Success:
```json
{
  "success": true,
  "data": {},
  "message": "Request successful"
}
```

Error:
```json
{
  "success": false,
  "data": null,
  "message": "Something went wrong",
  "error": "Detailed error"
}
```
